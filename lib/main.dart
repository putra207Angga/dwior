import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:get/get.dart';

import 'package:dwior/infrastructure/navigation/bindings/controllers/global.binding.dart';
import 'package:dwior/infrastructure/navigation/navigation.dart';
import 'package:dwior/infrastructure/navigation/routes.dart';
import 'package:dwior/infrastructure/dal/local_database/hive_service.dart';
import 'package:dwior/infrastructure/dal/local_database/sync_manager.dart';
import 'package:dwior/infrastructure/dal/services/branch.service.dart';
import 'package:dwior/infrastructure/dal/services/online_order.service.dart';
import 'package:dwior/infrastructure/dal/services/firebase_config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID', null);

  // Initialize Hive database
  await HiveService.init();

  // Initialize Firebase
  try {
    await FirebaseConfig.initialize();
  } catch (e) {
    debugPrint('Firebase initialization failed: $e');
  }

  // Initialize SyncManager
  Get.put(SyncManager());

  // Initialize Services
  await Get.putAsync(() => BranchService().init());
  await Get.putAsync(() => OnlineOrderService().init());

  final String initialRoute = await Routes.initialRoute;
  runApp(Main(initialRoute: initialRoute));
}

class Main extends StatelessWidget {
  final String initialRoute;
  const Main({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialRoute: initialRoute,
      getPages: Nav.routes,
      initialBinding: GlobalBinding(),
      debugShowCheckedModeBanner: false,
    );
  }
}
