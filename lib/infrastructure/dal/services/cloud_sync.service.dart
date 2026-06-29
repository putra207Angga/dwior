import 'package:dwior/domain/main.domains.dart';
import 'package:dwior/infrastructure/dal/services/providers/firebase_sync_provider.dart';
import 'package:dwior/infrastructure/dal/services/providers/supabase_sync_provider.dart';
import 'package:dwior/infrastructure/dal/services/providers/custom_rest_provider.dart';
import 'package:dwior/infrastructure/dal/services/backup_service.dart';
import 'package:dwior/infrastructure/dal/services/data_encryption.service.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dwior/infrastructure/dal/local_database/hive_service.dart';

class CloudSyncService extends GetxService {
  final isOnline = false.obs;
  final isSyncing = false.obs;
  final lastSyncTime = Rx<DateTime?>(null);

  // Available Providers
  late final Rx<CloudProvider> activeProvider;

  // Settings observables
  final rxUrl = ''.obs;
  final rxKey = ''.obs;
  final rxProviderType = 'firebase'.obs; // firebase, supabase, rest

  final BackupService _backupService = BackupService();
  final HiveService _hiveService = HiveService.instance;
  final DataEncryptionService _encryption = Get.find<DataEncryptionService>();

  @override
  void onInit() {
    super.onInit();
    // Safety: Initialize with NoOp first, then try to load real provider
    activeProvider = Rx<CloudProvider>(NoOpCloudProvider());
    _loadProviderConfig();
    _initConnectivity();
    _startAutoSync();
  }

  void _loadProviderConfig() {
    try {
      final savedType = _hiveService.getSetting(
        'sync_provider_type',
        defaultValue: 'firebase',
      );
      rxProviderType.value = savedType;

      if (savedType == 'firebase') {
        activeProvider.value = FirebaseSyncProvider();
      } else if (savedType != 'firebase') {
        final encryptedUrl = _hiveService.getSetting(
          'sync_url',
          defaultValue: '',
        );
        final encryptedKey = _hiveService.getSetting(
          'sync_key',
          defaultValue: '',
        );

        rxUrl.value = _encryption.decryptData(encryptedUrl);
        rxKey.value = _encryption.decryptData(encryptedKey);

        if (savedType == 'supabase') {
          activeProvider.value = SupabaseSyncProvider(
            apiUrl: rxUrl.value,
            apiKey: rxKey.value,
          );
        } else if (savedType == 'rest') {
          activeProvider.value = CustomRESTSyncProvider(
            apiUrl: rxUrl.value,
            apiKey: rxKey.value,
          );
        }
      }
    } catch (e) {
      debugPrint('Failed to load sync provider: $e');
      activeProvider.value = NoOpCloudProvider();
    }
  }

  Future<void> updateProviderConfig({
    required String type,
    String? url,
    String? key,
  }) async {
    rxProviderType.value = type;
    if (url != null) rxUrl.value = url;
    if (key != null) rxKey.value = key;

    // Save to Hive with encryption
    await _hiveService.saveSetting('sync_provider_type', type);
    if (url != null) {
      await _hiveService.saveSetting('sync_url', _encryption.encryptData(url));
    }
    if (key != null) {
      await _hiveService.saveSetting('sync_key', _encryption.encryptData(key));
    }

    // Update active provider
    try {
      if (type == 'firebase') {
        activeProvider.value = FirebaseSyncProvider();
      } else if (type == 'supabase') {
        activeProvider.value = SupabaseSyncProvider(
          apiUrl: rxUrl.value,
          apiKey: rxKey.value,
        );
      } else if (type == 'rest') {
        activeProvider.value = CustomRESTSyncProvider(
          apiUrl: rxUrl.value,
          apiKey: rxKey.value,
        );
      }
    } catch (e) {
      debugPrint('Failed to set provider: $e');
      activeProvider.value = NoOpCloudProvider();
    }

    await syncAll(); // Trigger sync after config change
  }

  void _initConnectivity() {
    Connectivity().onConnectivityChanged.listen((results) {
      isOnline.value =
          results.isNotEmpty && !results.contains(ConnectivityResult.none);
    });
  }

  void _startAutoSync() {
    Future.delayed(const Duration(minutes: 5), () {
      if (!isClosed) {
        syncAll();
        _startAutoSync();
      }
    });
  }

  Future<void> syncAll({bool forceFullSync = false}) async {
    if (!isOnline.value || isSyncing.value) return;

    isSyncing.value = true;
    try {
      final collections = [
        'products',
        'transactions',
        'customers',
        'inventory',
        'employees',
        'payments',
      ];

      for (var col in collections) {
        if (forceFullSync) {
          await _syncFullCollection(col);
        } else {
          await _syncIncrementalCollection(col);
        }
      }
      lastSyncTime.value = DateTime.now();
    } catch (e) {
      debugPrint('Sync error: $e');
    } finally {
      isSyncing.value = false;
    }
  }

  Future<void> _syncIncrementalCollection(String col) async {
    final dirtyIds = _hiveService.getDirtyIds(col);
    if (dirtyIds.isEmpty) return;

    final box = await Hive.openBox(col);

    // Process in chunks of 50 to keep memory low
    const int chunkSize = 50;
    for (var i = 0; i < dirtyIds.length; i += chunkSize) {
      final end = (i + chunkSize < dirtyIds.length)
          ? i + chunkSize
          : dirtyIds.length;
      final chunkIds = dirtyIds.sublist(i, end);

      final Map<String, dynamic> chunkData = {};
      for (var id in chunkIds) {
        final data = box.get(id);
        if (data != null) {
          chunkData[id] = data;
        }
      }

      if (chunkData.isNotEmpty) {
        await activeProvider.value.syncAll({col: chunkData.values.toList()});
        await _hiveService.clearDirtyIds(col, chunkIds);
      }
    }

    await _hiveService.updateLastSync(col);
  }

  Future<void> _syncFullCollection(String col) async {
    final box = await Hive.openBox(col);
    final allValues = box.values.toList();

    if (allValues.isNotEmpty) {
      await activeProvider.value.uploadCollection(col, allValues);
      // After full sync, assume nothing is dirty
      final allIds = box.keys.map((e) => e.toString()).toList();
      await _hiveService.clearDirtyIds(col, allIds);
      await _hiveService.updateLastSync(col);
    }
  }

  // Backup & Restore delegates
  Future<String> createLocalBackup() => _backupService.createBackup();

  Future<void> restoreFromLocal(String path) async {
    isSyncing.value = true;
    try {
      await _backupService.restoreBackup(path);
      // Optional: Trigger full sync after restore
    } finally {
      isSyncing.value = false;
    }
  }

  Future<void> setProvider(CloudProvider provider) async {
    activeProvider.value = provider;
    await syncAll(); // Initial sync with new provider
  }
}
