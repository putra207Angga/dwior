import 'package:get/get.dart';
import 'package:dwior/presentation/kitchen/controllers/kitchen.controller.dart';

class KitchenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<KitchenController>(() => KitchenController());
  }
}
