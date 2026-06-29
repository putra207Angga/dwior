import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/dal/services/order.service.dart';

enum AdminMenu {
  dashboard,
  inventory,
  transactions,
  employees,
  promotions,
  crmDashboard,
  customers,
  loyaltyConfig,
  assets,
  bookings,
  suppliers,
  branches,
  reports,
  more,
}

class AdminController extends GetxController {
  OrderService get _orderService => Get.find<OrderService>();

  // Navigation State
  final currentMenu = AdminMenu.dashboard.obs;

  // Dashboard Stats
  final totalRevenue = 12500000.0.obs;
  final totalOrders = 234.obs;
  final performanceScore = 98.obs;

  // Trends
  final revenueTrend = "+2.5%".obs;
  final ordersTrend = "+12%".obs;
  final performanceTrend = "Sangat Baik".obs;

  // Mock Weekly Data for Chart (Revenue in IDR)
  final weeklySales = <double>[
    6500000.0,
    8200000.0,
    7100000.0,
    9800000.0,
    11500000.0,
    10200000.0,
    14500000.0,
  ].obs;

  // Inventory
  final inventory = <InventoryItem>[
    InventoryItem(
      id: "1",
      name: "Biji Kopi (Arabica)",
      category: "Bahan Baku",
      stock: 15.5,
      unit: "kg",
      threshold: 5.0,
      costPrice: 150000,
      sellingPrice: 0,
      industry: "cafe",
      metadata: {"expired_date": "2024-12-31", "origin": "Aceh Gayo"},
    ),
    InventoryItem(
      id: "2",
      name: "Susu Segar",
      category: "Bahan Baku",
      stock: 8.0,
      unit: "L",
      threshold: 10.0,
      costPrice: 18000,
      sellingPrice: 0,
      industry: "cafe",
      metadata: {"temperature": "4°C"},
    ),
    InventoryItem(
      id: "3",
      name: "Gula Pasir",
      category: "Bahan Baku",
      stock: 25.0,
      unit: "kg",
      threshold: 10.0,
      costPrice: 14000,
      sellingPrice: 0,
      industry: "retail",
    ),
    InventoryItem(
      id: "4",
      name: "Toyota Avanza 2018",
      category: "Unit Dagang",
      stock: 1.0,
      unit: "unit",
      threshold: 0.0,
      sku: "AVZ-2018-001",
      costPrice: 150000000,
      sellingPrice: 165000000,
      industry: "showroom",
      metadata: {
        "year": "2018",
        "transmission": "Automatic",
        "mileage": "45.000 km",
        "plate_number": "B 1234 ABC",
      },
    ),
  ].obs;

  // Mock Employees
  final employees = <User>[
    User(
      id: "1",
      name: "Admin Utama",
      email: "admin@dwior.com",
      role: UserRole.admin,
    ),
    User(
      id: "2",
      name: "Budi Kasir",
      email: "budi@dwior.com",
      role: UserRole.cashier,
    ),
    User(
      id: "3",
      name: "Siti Chef",
      email: "siti@email.com",
      role: UserRole.chef,
    ),
    User(
      id: "4",
      name: "Agus Kasir",
      email: "agus@dwior.com",
      role: UserRole.cashier,
    ),
  ].obs;

  // Transactions (Actual order history from service + mock)
  List<Order> get allTransactions => _orderService.orders;

  void changeMenu(AdminMenu menu) {
    currentMenu.value = menu;
    HapticFeedback.mediumImpact();
  }

  void updateStock(InventoryItem item, double amount) {
    final index = inventory.indexOf(item);
    if (index != -1) {
      inventory[index] = item.copyWith(
        stock: (item.stock + amount).clamp(0, 999),
      );
      HapticFeedback.selectionClick();
    }
  }

  void addInventoryItem({
    required String name,
    required String category,
    required double stock,
    required String unit,
    String? sku,
    double costPrice = 0,
    double sellingPrice = 0,
    double threshold = 5.0,
    String industry = "retail",
    Map<String, dynamic> metadata = const {},
  }) {
    inventory.add(
      InventoryItem(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        category: category,
        stock: stock,
        unit: unit,
        sku: sku,
        costPrice: costPrice,
        sellingPrice: sellingPrice,
        threshold: threshold,
        industry: industry,
        metadata: metadata,
      ),
    );
    HapticFeedback.mediumImpact();
  }

  void removeInventoryItem(InventoryItem item) {
    inventory.remove(item);
    HapticFeedback.mediumImpact();
  }

  void addEmployee(String name, String email, UserRole role) {
    employees.add(
      User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        email: email,
        role: role,
      ),
    );
    HapticFeedback.mediumImpact();
  }

  void removeEmployee(User user) {
    employees.remove(user);
    HapticFeedback.mediumImpact();
  }

  // --- CRM CUSTOMER STATE ---
  final customers = <Customer>[
    Customer(
      id: "C1",
      name: "Budi Santoso",
      phone: "08123456789",
      email: "budi@email.com",
      tier: LoyaltyTier.gold,
      points: 7500,
      joinDate: DateTime(2023, 5, 10),
      lastVisitDate: DateTime.now().subtract(const Duration(days: 2)),
      totalSpent: 12500000,
    ),
    Customer(
      id: "C2",
      name: "Siti Nurhaliza",
      phone: "08219876543",
      email: "siti@email.com",
      tier: LoyaltyTier.platinum,
      points: 18500,
      joinDate: DateTime(2022, 11, 15),
      lastVisitDate: DateTime.now().subtract(const Duration(days: 1)),
      totalSpent: 28500000,
    ),
    Customer(
      id: "C3",
      name: "Ahmad Wijaya",
      phone: "08567891234",
      tier: LoyaltyTier.silver,
      points: 2500,
      joinDate: DateTime(2024, 1, 20),
      lastVisitDate: DateTime.now().subtract(const Duration(days: 75)),
      totalSpent: 4200000,
    ),
    Customer(
      id: "C4",
      name: "Dewi Lestari",
      phone: "08191234567",
      tier: LoyaltyTier.bronze,
      points: 850,
      joinDate: DateTime(2024, 4, 05),
      lastVisitDate: DateTime.now().subtract(const Duration(days: 45)),
      totalSpent: 1200000,
    ),
    Customer(
      id: "C5",
      name: "Rudi Hermawan",
      phone: "08771234567",
      tier: LoyaltyTier.gold,
      points: 5400,
      joinDate: DateTime(2023, 8, 12),
      lastVisitDate: DateTime.now().subtract(const Duration(days: 32)),
      totalSpent: 8500000,
    ),
    Customer(
      id: "C6",
      name: "Linda Wahyuni",
      phone: "08139876543",
      tier: LoyaltyTier.silver,
      points: 3200,
      joinDate: DateTime(2023, 10, 05),
      lastVisitDate: DateTime.now().subtract(const Duration(days: 40)),
      totalSpent: 5100000,
    ),
  ].obs;

  // CRM Analytics
  int get championCount =>
      customers.where((c) => c.customerSegment == "Champion").length;
  int get loyalistCount =>
      customers.where((c) => c.customerSegment == "Loyalist").length;
  int get atRiskCount =>
      customers.where((c) => c.customerSegment == "At Risk").length;
  int get hibernatingCount =>
      customers.where((c) => c.customerSegment == "Hibernating").length;

  // Growth Analytics (Mock) - Weekly trend to match graph axis
  final customerGrowth = <double>[25.0, 42.0, 35.0, 68.0, 55.0, 84.0, 95.0].obs;
}
