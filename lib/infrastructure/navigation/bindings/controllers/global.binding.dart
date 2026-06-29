import 'package:get/get.dart';
import 'package:dwior/infrastructure/dal/services/auth.service.dart';
import 'package:dwior/infrastructure/dal/services/product.service.dart';
import 'package:dwior/infrastructure/dal/services/order.service.dart';
import 'package:dwior/infrastructure/dal/services/data_encryption.service.dart';
import 'package:dwior/infrastructure/dal/services/cloud_sync.service.dart';

class GlobalBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthService(), permanent: true);
    Get.put(ProductService(), permanent: true);
    Get.put(OrderService(), permanent: true);
    Get.put(DataEncryptionService(), permanent: true);
    Get.put(CloudSyncService(), permanent: true);
  }
}
