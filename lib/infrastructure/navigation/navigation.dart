import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:dwior/config.dart';
import 'package:dwior/presentation/admin/admin.screen.dart';
import 'package:dwior/presentation/auth/login.screen.dart';
import 'package:dwior/presentation/cashier/cashier.screen.dart';
import 'package:dwior/presentation/home/home.screen.dart';
import 'package:dwior/presentation/kitchen/kitchen.screen.dart';
import 'package:dwior/infrastructure/navigation/routes.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/navigation/middleware/auth_middleware.dart';
import 'package:dwior/infrastructure/navigation/middleware/access_middleware.dart';
import 'bindings/controllers/controllers_bindings.dart';
import 'bindings/controllers/login.controller.binding.dart';
import 'bindings/controllers/cashier.controller.binding.dart';
import 'bindings/controllers/kitchen.controller.binding.dart';
import 'bindings/controllers/admin.controller.binding.dart';

class EnvironmentsBadge extends StatelessWidget {
  final Widget child;
  const EnvironmentsBadge({super.key, required this.child});
  @override
  Widget build(BuildContext context) {
    var env = ConfigEnvironments.getEnvironments()['env'];
    return env != Environments.production
        ? Banner(
            location: BannerLocation.topStart,
            message: env!,
            color: env == Environments.qas ? Colors.blue : Colors.purple,
            child: child,
          )
        : SizedBox(child: child);
  }
}

class Nav {
  static List<GetPage> routes = [
    GetPage(
      name: Routes.home,
      page: () => const HomeScreen(),
      binding: HomeControllerBinding(),
    ),
    GetPage(
      name: Routes.login,
      page: () => const LoginScreen(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: Routes.cashier,
      page: () => const CashierScreen(),
      binding: CashierBinding(),
      middlewares: [
        AuthMiddleware(),
        AccessMiddleware(
          allowedRoles: [UserRole.owner, UserRole.admin, UserRole.cashier],
        ),
      ],
    ),
    GetPage(
      name: Routes.admin,
      page: () => const AdminScreen(),
      binding: AdminBinding(),
      middlewares: [
        AuthMiddleware(),
        AccessMiddleware(
          allowedRoles: [UserRole.owner, UserRole.admin, UserRole.stockManager],
        ),
      ],
    ),
    GetPage(
      name: Routes.kitchen,
      page: () => const KitchenScreen(),
      binding: KitchenBinding(),
      middlewares: [
        AuthMiddleware(),
        AccessMiddleware(
          allowedRoles: [UserRole.owner, UserRole.admin, UserRole.chef],
        ),
      ],
    ),
  ];
}
