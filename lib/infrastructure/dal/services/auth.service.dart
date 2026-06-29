import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/navigation/routes.dart';

class AuthService extends GetxService {
  final _user = Rxn<User>();
  User? get currentUser => _user.value;
  bool get isAuthenticated => _user.value != null;

  @override
  void onInit() {
    super.onInit();
    // In a real app, we'd check local storage here
    debugPrint("AuthService initialized");
  }

  Future<User?> login(String email, String password, UserRole role) async {
    await Future.delayed(const Duration(seconds: 1));

    // Mock user creation based on role
    _user.value = User(
      id: "u1",
      name: "Mock ${role.name.toUpperCase()}",
      email: email,
      role: role,
    );

    return _user.value;
  }

  void logout() {
    _user.value = null;
    Get.offAllNamed(Routes.login);
  }
}
