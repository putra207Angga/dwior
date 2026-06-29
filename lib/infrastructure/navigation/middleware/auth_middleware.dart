import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/infrastructure/dal/services/auth.service.dart';
import 'package:dwior/infrastructure/navigation/routes.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final authService = Get.find<AuthService>();

    if (!authService.isAuthenticated) {
      return const RouteSettings(name: Routes.login);
    }

    return null;
  }
}
