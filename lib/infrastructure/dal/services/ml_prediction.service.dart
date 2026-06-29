import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
// ML libraries are optional - uncomment if needed
// import 'package:ml_algo/ml_algo.dart';
// import 'package:ml_dataframe/ml_dataframe.dart';

class MLPredictionService extends GetxService {
  // Sales Forecasting
  Future<List<double>> forecastSales({
    required List<double> historicalSales,
    required int daysToForecast,
  }) async {
    try {
      // Simple moving average for demo
      final forecast = <double>[];
      final windowSize = 7;

      for (var i = 0; i < daysToForecast; i++) {
        final recentData = historicalSales.length >= windowSize
            ? historicalSales.sublist(historicalSales.length - windowSize)
            : historicalSales;

        final average = recentData.reduce((a, b) => a + b) / recentData.length;
        forecast.add(average);
        historicalSales.add(average);
      }

      return forecast;
    } catch (e) {
      debugPrint('Forecast error: $e');
      return [];
    }
  }

  // Demand Prediction
  Future<Map<String, double>> predictDemand({
    required Map<String, List<int>> productSalesHistory,
  }) async {
    final predictions = <String, double>{};

    for (var entry in productSalesHistory.entries) {
      final productId = entry.key;
      final sales = entry.value;

      if (sales.isEmpty) {
        predictions[productId] = 0;
        continue;
      }

      // Simple average for demo
      final average = sales.reduce((a, b) => a + b) / sales.length;
      predictions[productId] = average;
    }

    return predictions;
  }

  // Inventory Optimization
  Future<Map<String, int>> optimizeInventory({
    required Map<String, int> currentStock,
    required Map<String, double> predictedDemand,
    required int daysToStock,
  }) async {
    final recommendations = <String, int>{};

    for (var entry in predictedDemand.entries) {
      final productId = entry.key;
      final dailyDemand = entry.value;
      final current = currentStock[productId] ?? 0;

      final recommended = (dailyDemand * daysToStock).ceil();
      final toOrder = recommended - current;

      if (toOrder > 0) {
        recommendations[productId] = toOrder;
      }
    }

    return recommendations;
  }

  // Customer Segmentation (K-Means clustering)
  Future<Map<String, String>> segmentCustomers({
    required List<Map<String, dynamic>> customerData,
  }) async {
    final segments = <String, String>{};

    // Simple segmentation based on purchase frequency and amount
    for (var customer in customerData) {
      final customerId = customer['id'] as String;
      final purchaseCount = customer['purchaseCount'] as int;
      final totalSpent = customer['totalSpent'] as double;

      if (purchaseCount > 10 && totalSpent > 1000000) {
        segments[customerId] = 'VIP';
      } else if (purchaseCount > 5) {
        segments[customerId] = 'Returning';
      } else {
        segments[customerId] = 'New';
      }
    }

    return segments;
  }

  // Price Optimization
  Future<Map<String, double>> optimizePrices({
    required Map<String, Map<String, dynamic>> productData,
  }) async {
    final optimizedPrices = <String, double>{};

    for (var entry in productData.entries) {
      final productId = entry.key;
      final data = entry.value;

      final cost = data['cost'] as double;
      // Simple markup optimization
      final targetMargin = 0.4; // 40% margin
      final optimizedPrice = cost / (1 - targetMargin);

      optimizedPrices[productId] = optimizedPrice;
    }

    return optimizedPrices;
  }

  // Churn Prediction
  Future<Map<String, double>> predictChurn({
    required List<Map<String, dynamic>> customerActivity,
  }) async {
    final churnProbability = <String, double>{};

    for (var customer in customerActivity) {
      final customerId = customer['id'] as String;
      final daysSinceLastPurchase = customer['daysSinceLastPurchase'] as int;
      final averagePurchaseInterval =
          customer['averagePurchaseInterval'] as double;

      // Simple churn prediction
      final ratio = daysSinceLastPurchase / averagePurchaseInterval;
      final probability = ratio > 2 ? 0.8 : (ratio > 1.5 ? 0.5 : 0.2);

      churnProbability[customerId] = probability;
    }

    return churnProbability;
  }

  // Product Recommendations
  Future<List<String>> recommendProducts({
    required String customerId,
    required List<String> purchaseHistory,
    required Map<String, List<String>> productAssociations,
  }) async {
    final recommendations = <String>[];

    for (var productId in purchaseHistory) {
      final associated = productAssociations[productId] ?? [];
      recommendations.addAll(associated);
    }

    // Remove duplicates and products already purchased
    return recommendations.toSet().difference(purchaseHistory.toSet()).toList();
  }
}
