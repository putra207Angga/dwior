import 'package:get/get.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/dal/services/product.service.dart';
import 'package:dwior/infrastructure/dal/services/order.service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:dwior/infrastructure/theme/colors.dart';

class CashierController extends GetxController {
  final _productService = Get.find<ProductService>();
  final _orderService = Get.find<OrderService>();

  final categories = <String>[].obs;
  final selectedCategory = "".obs;
  final products = <Product>[].obs;
  final cart = <Product, int>{}.obs;
  final searchQuery = "".obs;

  int get cartCount => cart.values.fold(0, (sum, qty) => sum + qty);

  // Promo code
  final promoCodeController = TextEditingController();
  final appliedPromo = Rxn<Promo>();
  final promoError = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    categories.assignAll(await _productService.getCategories());
    if (categories.isNotEmpty) {
      selectedCategory.value = categories.first;
    }
    products.assignAll(await _productService.getProducts());
  }

  List<Product> get filteredProducts {
    if (searchQuery.value.isNotEmpty) {
      return products
          .where(
            (p) =>
                p.name.toLowerCase().contains(searchQuery.value.toLowerCase()),
          )
          .toList();
    }
    return products.where((p) => p.category == selectedCategory.value).toList();
  }

  void addToCart(Product product) {
    if (cart.containsKey(product)) {
      cart[product] = cart[product]! + 1;
    } else {
      cart[product] = 1;
    }
    HapticFeedback.lightImpact();
  }

  void removeFromCart(Product product) {
    if (cart.containsKey(product) && cart[product]! > 1) {
      cart[product] = cart[product]! - 1;
      HapticFeedback.lightImpact();
    } else {
      cart.remove(product);
      HapticFeedback.mediumImpact();
    }
  }

  double get subtotal => cart.entries.fold(
    0,
    (sum, entry) => sum + (entry.key.price * entry.value),
  );

  double get discount {
    if (appliedPromo.value == null) return 0;
    final promo = appliedPromo.value!;

    switch (promo.type) {
      case PromoType.percentage:
        return subtotal * (promo.value / 100);
      case PromoType.fixedAmount:
        return promo.value;
      case PromoType.buyOneGetOne:
        // Simplified: discount 50% of subtotal
        return subtotal * 0.5;
      case PromoType.bundle:
        return promo.value;
      case PromoType.happyHour:
        return subtotal * (promo.value / 100);
    }
  }

  double get tax => (subtotal - discount) * 0.1;
  double get total => subtotal - discount + tax;

  void applyPromoCode() {
    final code = promoCodeController.text.trim().toUpperCase();

    if (code.isEmpty) {
      promoError.value = 'Masukkan kode promo';
      return;
    }

    // Mock promo validation - in production, load from Hive
    final mockPromos = [
      Promo(
        id: '1',
        name: 'DISKON20',
        type: PromoType.percentage,
        value: 20,
        startDate: DateTime.now().subtract(const Duration(days: 30)),
        endDate: DateTime.now().add(const Duration(days: 30)),
        isActive: true,
        currentUsage: 10,
        maxUsage: 100,
      ),
      Promo(
        id: '2',
        name: 'CASHBACK50K',
        type: PromoType.fixedAmount,
        value: 50000,
        startDate: DateTime.now().subtract(const Duration(days: 15)),
        endDate: DateTime.now().add(const Duration(days: 15)),
        isActive: true,
        currentUsage: 5,
        maxUsage: 50,
      ),
    ];

    final promo = mockPromos.firstWhereOrNull((p) => p.name == code);

    if (promo == null) {
      promoError.value = 'Kode promo tidak valid';
      appliedPromo.value = null;
      return;
    }

    if (!promo.isActive) {
      promoError.value = 'Promo tidak aktif';
      appliedPromo.value = null;
      return;
    }

    if (!promo.isValid()) {
      promoError.value = 'Promo sudah kadaluarsa';
      appliedPromo.value = null;
      return;
    }

    if (promo.maxUsage != null && promo.currentUsage >= promo.maxUsage!) {
      promoError.value = 'Promo sudah mencapai batas penggunaan';
      appliedPromo.value = null;
      return;
    }

    appliedPromo.value = promo;
    promoError.value = '';
    HapticFeedback.mediumImpact();

    Get.snackbar(
      'Berhasil!',
      'Promo ${promo.name} berhasil diterapkan',
      backgroundColor: POSColors.success,
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
    );
  }

  void removePromo() {
    appliedPromo.value = null;
    promoCodeController.clear();
    promoError.value = '';
    HapticFeedback.lightImpact();
  }

  Future<void> placeOrder() async {
    if (cart.isEmpty) return;

    final items = cart.entries
        .map((e) => OrderItem(product: e.key, quantity: e.value))
        .toList();

    final newOrder = Order(
      id: DateTime.now().millisecondsSinceEpoch.toString().substring(7),
      items: items,
      timestamp: DateTime.now(),
      status: OrderStatus.pending,
      customerName:
          "Pelanggan #${DateTime.now().minute}${DateTime.now().second}",
    );

    await _orderService.placeOrder(newOrder);

    // Update promo usage if applied
    if (appliedPromo.value != null) {
      appliedPromo.value!.currentUsage++;
      // In production, save to Hive here
    }

    cart.clear();
    appliedPromo.value = null;
    promoCodeController.clear();
    promoError.value = '';
    HapticFeedback.heavyImpact();

    Get.dialog(_buildSuccessDialog(newOrder), barrierDismissible: false);
  }

  Widget _buildSuccessDialog(Order order) {
    return Center(
      child: TweenAnimationBuilder<double>(
        duration: const Duration(milliseconds: 600),
        tween: Tween(begin: 0.0, end: 1.0),
        curve: Curves.elasticOut,
        builder: (context, value, child) => Transform.scale(
          scale: value,
          child: Material(
            color: Colors.transparent,
            child: Container(
              width: 400,
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(40),
                boxShadow: [
                  BoxShadow(
                    color: POSColors.primary.withValues(alpha: 0.1),
                    blurRadius: 40,
                    offset: const Offset(0, 20),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: const BoxDecoration(
                      color: POSColors.primarySubtle,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_circle_rounded,
                      color: POSColors.primary,
                      size: 64,
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    "Pesanan Berhasil!",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      color: POSColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Pesanan #${order.id} telah dikirim untuk diproses.",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: POSColors.textSecondary,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 48),
                  SizedBox(
                    width: double.infinity,
                    height: 64,
                    child: ElevatedButton(
                      onPressed: () => Get.back(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: POSColors.primary,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Text(
                        "LANJUT BERJUALAN",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
