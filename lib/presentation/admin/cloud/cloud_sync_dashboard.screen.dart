import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/infrastructure/dal/services/cloud_sync.service.dart';
import 'package:intl/intl.dart';
import 'package:dwior/infrastructure/theme/widgets/pressable_scale.dart';

class CloudSyncDashboard extends GetView<CloudSyncService> {
  const CloudSyncDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: POSColors.background,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  _buildSyncStatus(),
                  const SizedBox(height: 24),
                  _buildProviderConfiguration(),
                  const SizedBox(height: 24),
                  _buildBackupActions(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: POSColors.softShadow,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: POSColors.primaryGradient,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.cloud_sync_rounded,
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Cloud Sync & Backup',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: POSColors.textPrimary,
                  ),
                ),
                Text(
                  'Amankan data Anda di berbagai platform cloud',
                  style: TextStyle(
                    fontSize: 14,
                    color: POSColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSyncStatus() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: POSColors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Status Sinkronisasi',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: POSColors.textPrimary,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              _buildSimpleStatusCard(
                'Koneksi',
                controller.isOnline.value ? 'Online' : 'Offline',
                controller.isOnline.value ? POSColors.success : POSColors.error,
                controller.isOnline.value ? Icons.cloud_done : Icons.cloud_off,
              ),
              const SizedBox(width: 16),
              _buildSimpleStatusCard(
                'Provider Aktif',
                controller.activeProvider.value.name,
                POSColors.primary,
                Icons.settings_input_component_rounded,
              ),
              const SizedBox(width: 16),
              _buildSimpleStatusCard(
                'Sinkron Terakhir',
                controller.lastSyncTime.value == null
                    ? 'Belum pernah'
                    : DateFormat(
                        'HH:mm:ss',
                      ).format(controller.lastSyncTime.value!),
                POSColors.textSecondary,
                Icons.access_time_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSimpleStatusCard(
    String title,
    String value,
    Color color,
    IconData icon,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.1)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 11,
                      color: POSColors.textSubtle,
                    ),
                  ),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProviderConfiguration() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: POSColors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Konfigurasi Cloud Storage',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: POSColors.textPrimary,
            ),
          ),
          const SizedBox(height: 20),
          _buildProviderToggle(),
          const SizedBox(height: 24),
          if (controller.rxProviderType.value == 'firebase')
            _buildFirebaseConfigView()
          else if (controller.rxProviderType.value == 'supabase')
            _buildGenericConfigView('Supabase')
          else
            _buildGenericConfigView('Custom REST'),
          const SizedBox(height: 24),
          Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => controller.syncAll(),
                  icon: Obx(
                    () => controller.isSyncing.value
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.sync_rounded),
                  ),
                  label: Text(
                    controller.isSyncing.value
                        ? 'Sinkronisasi...'
                        : 'Sinkronkan Sekarang',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: POSColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _confirmFullSync(),
                  icon: const Icon(Icons.cloud_upload_rounded),
                  label: const Text('Unggah Semua (Full Sync)'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: POSColors.textSecondary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: const BorderSide(color: POSColors.border),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProviderToggle() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: POSColors.background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          _buildToggleOption(
            'Firebase',
            controller.rxProviderType.value == 'firebase',
            () => controller.updateProviderConfig(type: 'firebase'),
          ),
          _buildToggleOption(
            'Supabase',
            controller.rxProviderType.value == 'supabase',
            () => _showConfigDialog('supabase'),
          ),
          _buildToggleOption(
            'Custom REST',
            controller.rxProviderType.value == 'rest',
            () => _showConfigDialog('rest'),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleOption(String label, bool isSelected, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            boxShadow: isSelected ? POSColors.softShadow : null,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? POSColors.primary : POSColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFirebaseConfigView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Firebase Firestore (Connected)',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: POSColors.success,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Aplikasi terhubung ke Firestore instance bawaan. Semua data akan disimpan secara real-time di koleksi cloud.',
          style: TextStyle(fontSize: 13, color: POSColors.textSecondary),
        ),
      ],
    );
  }

  Widget _buildGenericConfigView(String providerName) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$providerName Configuration',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            TextButton.icon(
              onPressed: () =>
                  _showConfigDialog(controller.rxProviderType.value),
              icon: const Icon(Icons.edit, size: 16),
              label: const Text('Ubah'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _buildConfigItem('Endpoint', controller.rxUrl.value),
        const SizedBox(height: 8),
        _buildConfigItem('API Key', '••••••••••••'),
      ],
    );
  }

  Widget _buildConfigItem(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: POSColors.background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Text(
            '$label:',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          ),
          const SizedBox(width: 8),
          Text(value, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildBackupActions() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: POSColors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Pencadangan Lokal (JSON)',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: POSColors.textPrimary,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: PressableScale(
                  onTap: () async {
                    final path = await controller.createLocalBackup();
                    Get.snackbar(
                      'Sukses',
                      'Backup disimpan di: $path',
                      backgroundColor: POSColors.success,
                      colorText: Colors.white,
                    );
                  },
                  child: _buildActionBtn(
                    Icons.file_download_rounded,
                    'Buat Backup Baru',
                    'Ekspor ke JSON',
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: PressableScale(
                  onTap: () async {
                    final result = await FilePicker.platform.pickFiles(
                      type: FileType.custom,
                      allowedExtensions: ['json'],
                    );
                    if (result != null) {
                      await controller.restoreFromLocal(
                        result.files.single.path!,
                      );
                      Get.snackbar(
                        'Sukses',
                        'Data berhasil dipulihkan',
                        backgroundColor: POSColors.success,
                        colorText: Colors.white,
                      );
                    }
                  },
                  child: _buildActionBtn(
                    Icons.file_upload_rounded,
                    'Pulihkan Data',
                    'Impor dari JSON',
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionBtn(IconData icon, String title, String sub) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: POSColors.border),
      ),
      child: Column(
        children: [
          Icon(icon, color: POSColors.primary, size: 32),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
          Text(
            sub,
            style: const TextStyle(fontSize: 11, color: POSColors.textSubtle),
          ),
        ],
      ),
    );
  }

  void _confirmFullSync() {
    Get.dialog(
      AlertDialog(
        title: const Text('Konfirmasi Full Sync'),
        content: const Text(
          'Tindakan ini akan mengunggah seluruh data lokal Anda ke cloud. Ini mungkin memakan waktu lebih lama dan menggunakan lebih banyak kuota data. Lanjutkan?',
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              Get.back();
              controller.syncAll(forceFullSync: true);
            },
            style: ElevatedButton.styleFrom(backgroundColor: POSColors.primary),
            child: const Text('Ya, Unggah Semua'),
          ),
        ],
      ),
    );
  }

  void _showConfigDialog(String type) {
    final urlController = TextEditingController(text: controller.rxUrl.value);
    final keyController = TextEditingController(text: controller.rxKey.value);
    final isSupabase = type == 'supabase';

    Get.dialog(
      AlertDialog(
        title: Text('Setup ${type.toUpperCase()}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: urlController,
              decoration: InputDecoration(
                labelText: isSupabase ? 'Supabase Project URL' : 'Server URL',
                hintText: isSupabase
                    ? 'https://xyz.supabase.co'
                    : 'https://api.anda.com',
              ),
            ),
            TextField(
              controller: keyController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'API Authorization Key / Anon Key',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              if (urlController.text.isEmpty || keyController.text.isEmpty) {
                Get.snackbar('Error', 'URL dan Key tidak boleh kosong');
                return;
              }
              controller.updateProviderConfig(
                type: type,
                url: urlController.text,
                key: keyController.text,
              );
              Get.back();
            },
            child: const Text('Simpan & Hubungkan'),
          ),
        ],
      ),
    );
  }
}
