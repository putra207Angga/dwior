import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/dal/services/auth.service.dart';
import 'package:dwior/infrastructure/navigation/routes.dart';

class AccessMiddleware extends GetMiddleware {
  final List<UserRole> allowedRoles;

  AccessMiddleware({required this.allowedRoles});

  @override
  RouteSettings? redirect(String? route) {
    final authService = Get.find<AuthService>();
    final user = authService.currentUser;

    if (user == null) {
      return const RouteSettings(name: Routes.login);
    }

    if (!allowedRoles.contains(user.role)) {
      // Redirect to home or show unauthorized if role doesn't match
      Get.snackbar(
        "Access Denied",
        "You don't have permission to access this area.",
        backgroundColor: Colors.red.withValues(alpha: 0.1),
        colorText: Colors.red,
      );
      return const RouteSettings(name: Routes.home);
    }

    return null;
  }
}
