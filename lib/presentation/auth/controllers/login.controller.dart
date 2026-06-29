import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/dal/services/auth.service.dart';

class LoginController extends GetxController {
  final _authService = Get.find<AuthService>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;
  final obscureText = true.obs;
  final selectedRole = Rxn<UserRole>();

  void togglePasswordVisibility() => obscureText.value = !obscureText.value;

  void selectRole(UserRole role) {
    selectedRole.value = role;
  }

  Future<void> loginRequest() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar(
        "Peringatan",
        "Silakan masukkan email dan kata sandi",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    if (selectedRole.value == null) {
      Get.snackbar(
        "Peringatan",
        "Silakan pilih peran akses",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;

    // Simulate login via central service
    final user = await _authService.login(
      emailController.text,
      passwordController.text,
      selectedRole.value!,
    );

    isLoading.value = false;

    if (user != null) {
      _navigateBasedOnRole(selectedRole.value!);
    } else {
      Get.snackbar(
        "Login Gagal",
        "Email atau kata sandi tidak valid",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  void _navigateBasedOnRole(UserRole role) {
    switch (role) {
      case UserRole.owner:
      case UserRole.admin:
        Get.offAllNamed('/admin');
        break;
      case UserRole.cashier:
        Get.offAllNamed('/cashier');
        break;
      case UserRole.chef:
        Get.offAllNamed('/kitchen');
        break;
      case UserRole.stockManager:
        Get.offAllNamed('/admin');
        break;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
