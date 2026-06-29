import 'package:get/get.dart';
import 'package:dwior/presentation/cashier/controllers/cashier.controller.dart';

class CashierBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CashierController>(() => CashierController());
  }
}
