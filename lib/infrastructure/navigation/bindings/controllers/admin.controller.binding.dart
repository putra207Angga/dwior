import 'package:get/get.dart';
import 'package:dwior/presentation/admin/controllers/admin.controller.dart';
import 'package:dwior/presentation/admin/customers/customer_management.screen.dart';
import 'package:dwior/presentation/admin/tables/table_management.screen.dart';
import 'package:dwior/presentation/admin/reservations/reservation.screen.dart';
import 'package:dwior/presentation/admin/suppliers/supplier_management.screen.dart';
import 'package:dwior/presentation/admin/promotions/controllers/promo.controller.dart';
import 'package:dwior/presentation/admin/branches/multi_branch_dashboard.screen.dart';
import 'package:dwior/presentation/admin/reports/reports.screen.dart';
import 'package:dwior/presentation/admin/analytics/controllers/analytics.controller.dart';
import 'package:dwior/presentation/admin/employees/controllers/employee.controller.dart';
import 'package:dwior/presentation/admin/inventory/controllers/inventory_alert.controller.dart';
import 'package:dwior/presentation/admin/reports/payment_reconciliation.screen.dart';
import 'package:dwior/presentation/admin/reports/promo_analytics.screen.dart';

class AdminBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AdminController>(() => AdminController());
    Get.lazyPut<CustomerManagementController>(
      () => CustomerManagementController(),
    );
    Get.lazyPut<ResourceManagementController>(
      () => ResourceManagementController(),
    );
    Get.lazyPut<BookingController>(() => BookingController());
    Get.lazyPut<SupplierController>(() => SupplierController());
    Get.lazyPut<PromoController>(() => PromoController());
    Get.lazyPut<MultiBranchController>(() => MultiBranchController());
    Get.lazyPut<ReportsController>(() => ReportsController());
    Get.lazyPut<AnalyticsController>(() => AnalyticsController());
    Get.lazyPut<EmployeeController>(() => EmployeeController());
    Get.lazyPut<InventoryAlertController>(() => InventoryAlertController());
    Get.lazyPut<PaymentReconciliationController>(
      () => PaymentReconciliationController(),
    );
    Get.lazyPut<PromoAnalyticsController>(() => PromoAnalyticsController());
  }
}
