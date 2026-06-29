import 'package:get/get.dart';
import 'package:dwior/domain/core/models/main.models.dart';

class AnalyticsController extends GetxController {
  final selectedBranch = Rxn<Branch>();
  final selectedPeriod = 'week'.obs; // day, week, month, year

  // Sales comparison data
  Map<String, double> get salesByBranch {
    // Mock data - in production, calculate from actual orders
    return {
      'DWIOR Central': 45000000,
      'DWIOR Selatan': 38000000,
      'DWIOR Barat': 25000000,
    };
  }

  // Product performance
  List<Map<String, dynamic>> get topProducts {
    return [
      {'name': 'Nasi Goreng', 'sold': 450, 'revenue': 11250000},
      {'name': 'Mie Goreng', 'sold': 380, 'revenue': 8360000},
      {'name': 'Ayam Goreng', 'sold': 320, 'revenue': 9600000},
      {'name': 'Es Teh', 'sold': 520, 'revenue': 2600000},
      {'name': 'Jus Alpukat', 'sold': 280, 'revenue': 4200000},
    ];
  }

  // Customer analytics
  Map<String, int> get customerSegmentation {
    return {'New': 120, 'Returning': 350, 'VIP': 45};
  }

  // Sales forecast (simple linear projection)
  List<Map<String, dynamic>> get salesForecast {
    final now = DateTime.now();
    return List.generate(7, (index) {
      final date = now.add(Duration(days: index));
      final baseAmount = 1500000;
      final variance = (index % 2 == 0 ? 200000 : -100000);
      return {'date': date, 'predicted': baseAmount + variance};
    });
  }

  // Inventory turnover
  Map<String, double> get inventoryTurnover {
    return {'Nasi': 8.5, 'Ayam': 6.2, 'Sayuran': 12.3, 'Mie': 7.8};
  }

  // Employee productivity
  List<Map<String, dynamic>> get employeeProductivity {
    return [
      {'name': 'Siti Rahayu', 'orders': 85, 'revenue': 4250000},
      {'name': 'Ahmad Hidayat', 'orders': 78, 'revenue': 3900000},
      {'name': 'Dewi Lestari', 'orders': 92, 'revenue': 4600000},
    ];
  }

  // Profit margin analysis
  Map<String, Map<String, double>> get profitMargins {
    return {
      'Nasi Goreng': {'cost': 12000, 'price': 25000, 'margin': 52.0},
      'Mie Goreng': {'cost': 10000, 'price': 22000, 'margin': 54.5},
      'Ayam Goreng': {'cost': 18000, 'price': 30000, 'margin': 40.0},
    };
  }

  void selectBranch(Branch? branch) {
    selectedBranch.value = branch;
  }

  void selectPeriod(String period) {
    selectedPeriod.value = period;
  }
}
