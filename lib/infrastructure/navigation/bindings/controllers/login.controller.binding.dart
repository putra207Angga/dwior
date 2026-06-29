import 'package:get/get.dart';
import 'package:dwior/presentation/auth/controllers/login.controller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(() => LoginController());
  }
}
