import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/presentation/cashier/controllers/cashier.controller.dart';
import 'package:dwior/infrastructure/theme/widgets/pressable_scale.dart';
import 'package:dwior/infrastructure/theme/utils/formatter.dart';
import 'package:dwior/presentation/cashier/widgets/customer_lookup.widget.dart';
import 'package:dwior/presentation/cashier/payment_selection.screen.dart';
import 'package:dwior/infrastructure/dal/local_database/sync_manager.dart';

class CashierScreen extends GetView<CashierController> {
  const CashierScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: POSColors.background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 900;

          if (isMobile) {
            return SafeArea(
              child: Stack(
                children: [
                  _buildProductSection(isMobile: true),
                  _buildMobileCartOverlay(),
                ],
              ),
            );
          }

          return Row(
            children: [
              // Left Side: Product Selection
              Expanded(flex: 3, child: _buildProductSection(isMobile: false)),

              // Right Side: Order Summary (Sidebar)
              Container(
                width: MediaQuery.of(context).size.width * 0.3,
                constraints: const BoxConstraints(minWidth: 350, maxWidth: 450),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(-5, 0),
                    ),
                  ],
                ),
                child: _buildOrderSidebar(context),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildProductSection({required bool isMobile}) {
    // Initialize CustomerLookupController if not already done
    if (!Get.isRegistered<CustomerLookupController>()) {
      Get.put(CustomerLookupController());
    }

    return Padding(
      padding: EdgeInsets.all(isMobile ? 16.0 : 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Customer Lookup Widget
          const CustomerLookupWidget(),
          SizedBox(height: isMobile ? 16 : 24),

          // Header
          if (!isMobile)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Terminal Kasir",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: POSColors.primary,
                      ),
                    ),
                    Text(
                      "Pilih produk untuk pesanan",
                      style: TextStyle(color: POSColors.textSecondary),
                    ),
                  ],
                ),
                Container(
                  width: 300,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: POSColors.border),
                  ),
                  child: TextField(
                    onChanged: (v) => controller.searchQuery.value = v,
                    decoration: const InputDecoration(
                      hintText: "Cari produk...",
                      prefixIcon: Icon(Icons.search, color: POSColors.primary),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Terminal Kasir",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: POSColors.primary,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: POSColors.border),
                  ),
                  child: TextField(
                    onChanged: (v) => controller.searchQuery.value = v,
                    decoration: const InputDecoration(
                      hintText: "Cari produk...",
                      prefixIcon: Icon(Icons.search, color: POSColors.primary),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          SizedBox(height: isMobile ? 20 : 32),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: controller.categories
                  .map(
                    (cat) => Obx(() {
                      bool isSelected =
                          controller.selectedCategory.value == cat;
                      return Padding(
                        padding: const EdgeInsets.only(right: 12.0),
                        child: PressableScale(
                          onTap: () => controller.selectedCategory.value = cat,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            padding: EdgeInsets.symmetric(
                              horizontal: isMobile ? 20 : 28,
                              vertical: isMobile ? 10 : 14,
                            ),
                            decoration: BoxDecoration(
                              gradient: isSelected
                                  ? POSColors.primaryGradient
                                  : null,
                              color: isSelected ? null : Colors.white,
                              borderRadius: BorderRadius.circular(
                                isMobile ? 12 : 16,
                              ),
                              boxShadow: isSelected
                                  ? POSColors.softShadow
                                  : null,
                              border: isSelected
                                  ? null
                                  : Border.all(color: POSColors.border),
                            ),
                            child: Text(
                              cat,
                              style: TextStyle(
                                fontSize: isMobile ? 13 : 14,
                                color: isSelected
                                    ? Colors.white
                                    : POSColors.textSecondary,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  )
                  .toList(),
            ),
          ),
          SizedBox(height: isMobile ? 20 : 32),

          // Product Grid
          Expanded(
            child: Obx(() {
              if (controller.filteredProducts.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.search_off_rounded,
                        size: isMobile ? 60 : 80,
                        color: POSColors.textSubtle.withValues(alpha: 0.2),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        controller.searchQuery.value.isEmpty
                            ? "Tidak ada produk"
                            : "Tidak ditemukan",
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: POSColors.textSecondary,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                );
              }
              return GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isMobile ? 2 : 3,
                  childAspectRatio: isMobile ? 0.75 : 0.85,
                  crossAxisSpacing: isMobile ? 12 : 20,
                  mainAxisSpacing: isMobile ? 12 : 20,
                ),
                itemCount: controller.filteredProducts.length,
                itemBuilder: (context, index) =>
                    _buildProductCard(controller.filteredProducts[index]),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(Product product) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 300),
      tween: Tween(begin: 0.8, end: 1.0),
      curve: Curves.elasticOut,
      builder: (context, value, child) => Transform.scale(
        scale: value,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: POSColors.softShadow,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  margin: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [POSColors.background, Colors.white],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.coffee_maker_rounded,
                      color: POSColors.primary.withValues(alpha: 0.15),
                      size: 48,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          POSFormatter.formatCurrency(product.price),
                          style: const TextStyle(
                            color: POSColors.primary,
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                          ),
                        ),
                        _buildAddButton(product),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAddButton(Product product) {
    return PressableScale(
      onTap: () => controller.addToCart(product),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: POSColors.primary,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: POSColors.primary.withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Icon(Icons.add_rounded, color: Colors.white, size: 20),
      ),
    );
  }

  Widget _buildOrderSidebar(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(32.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Selected",
                    style: TextStyle(
                      fontSize: 12,
                      color: POSColors.textSecondary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Item Pesanan",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: POSColors.textPrimary,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: POSColors.background,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.shopping_bag_outlined,
                  color: POSColors.primary,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Obx(
            () => AnimatedSize(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOut,
              child: controller.cart.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: POSColors.primary.withValues(alpha: 0.05),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.shopping_basket_outlined,
                              size: 40,
                              color: POSColors.primary.withValues(alpha: 0.2),
                            ),
                          ),
                          const SizedBox(height: 24),
                          const Text(
                            "Keranjang Kosong",
                            style: TextStyle(
                              color: POSColors.textPrimary,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Tambahkan produk untuk memulai",
                            style: TextStyle(
                              color: POSColors.textSecondary.withValues(
                                alpha: 0.6,
                              ),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: controller.cart.length,
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      itemBuilder: (context, index) {
                        final product = controller.cart.keys.elementAt(index);
                        final qty = controller.cart[product]!;
                        return Container(
                          margin: const EdgeInsets.only(bottom: 16.0),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: POSColors.background.withValues(alpha: 0.4),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: POSColors.softShadow,
                                ),
                                child: const Icon(
                                  Icons.coffee_rounded,
                                  color: POSColors.primary,
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                    Text(
                                      POSFormatter.formatCurrency(
                                        product.price * qty,
                                      ),
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: POSColors.primary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              _cartQuantityControls(product, qty),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(40)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 30,
                offset: const Offset(0, -10),
              ),
            ],
          ),
          child: Column(
            children: [
              _buildSummaryRow("Subtotal", () => controller.subtotal),
              const SizedBox(height: 16),

              // Promo Code Input
              Obx(() {
                if (controller.appliedPromo.value != null) {
                  // Show applied promo
                  return Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: POSColors.success.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: POSColors.success.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.local_offer,
                          color: POSColors.success,
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                controller.appliedPromo.value!.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: POSColors.success,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                '-${POSFormatter.formatCurrency(controller.discount)}',
                                style: const TextStyle(
                                  color: POSColors.success,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: controller.removePromo,
                          icon: const Icon(Icons.close, size: 20),
                          color: POSColors.textSecondary,
                        ),
                      ],
                    ),
                  );
                } else {
                  // Show promo input
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: controller.promoCodeController,
                              decoration: InputDecoration(
                                hintText: 'Kode Promo',
                                hintStyle: const TextStyle(
                                  color: POSColors.textSubtle,
                                  fontSize: 14,
                                ),
                                filled: true,
                                fillColor: POSColors.background,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none,
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                                prefixIcon: const Icon(
                                  Icons.local_offer_outlined,
                                  color: POSColors.textSecondary,
                                  size: 20,
                                ),
                              ),
                              textCapitalization: TextCapitalization.characters,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                          const SizedBox(width: 12),
                          ElevatedButton(
                            onPressed: controller.applyPromoCode,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: POSColors.primary,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 16,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text('Pakai'),
                          ),
                        ],
                      ),
                      if (controller.promoError.value.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 8, left: 4),
                          child: Text(
                            controller.promoError.value,
                            style: const TextStyle(
                              color: POSColors.error,
                              fontSize: 12,
                            ),
                          ),
                        ),
                    ],
                  );
                }
              }),
              const SizedBox(height: 16),

              _buildSummaryRow("Pajak (10%)", () => controller.tax),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Divider(height: 1),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Total Pembayaran",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: POSColors.textSecondary,
                    ),
                  ),
                  Obx(
                    () => Text(
                      POSFormatter.formatCurrency(controller.total),
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        color: POSColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 64,
                child: PressableScale(
                  onTap: () {
                    // Show payment selection dialog
                    Get.dialog(
                      Center(
                        child: PaymentSelectionScreen(
                          totalAmount: controller.total,
                          onConfirm: (payments) {
                            // Process order with selected payments
                            controller.placeOrder();

                            // Queue for offline sync if needed
                            final syncManager = Get.find<SyncManager>();
                            if (!syncManager.isOnline.value) {
                              syncManager.queueOrderForSync({
                                'orderId': DateTime.now().millisecondsSinceEpoch
                                    .toString(),
                                'total': controller.total,
                                'payments': payments
                                    .map(
                                      (p) => {
                                        'method': p.method.name,
                                        'amount': p.amount,
                                      },
                                    )
                                    .toList(),
                                'timestamp': DateTime.now().toIso8601String(),
                              });
                            }
                          },
                        ),
                      ),
                      barrierDismissible: true,
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: POSColors.primaryGradient,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: POSColors.primary.withValues(alpha: 0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "SELESAIKAN PESANAN",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(width: 12),
                        Icon(Icons.arrow_forward_rounded, color: Colors.white),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _cartQuantityControls(Product product, int qty) {
    return Row(
      children: [
        _qtyBtn(Icons.remove_rounded, () => controller.removeFromCart(product)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Text(
            "$qty",
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
          ),
        ),
        _qtyBtn(Icons.add_rounded, () => controller.addToCart(product)),
      ],
    );
  }

  Widget _qtyBtn(IconData icon, VoidCallback onTap) {
    return PressableScale(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: POSColors.border),
        ),
        child: Icon(icon, size: 16, color: POSColors.primary),
      ),
    );
  }

  Widget _buildSummaryRow(String label, double Function() valueGetter) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: POSColors.textSecondary)),
        Obx(
          () => Text(
            POSFormatter.formatCurrency(valueGetter()),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileCartOverlay() {
    return Positioned(
      bottom: 24,
      left: 24,
      right: 24,
      child: Obx(() {
        if (controller.cart.isEmpty) return const SizedBox.shrink();

        return PressableScale(
          onTap: () {
            // Show cart as bottom sheet
            Get.bottomSheet(
              Container(
                height: Get.height * 0.8,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: _buildOrderSidebar(Get.context!),
              ),
              isScrollControlled: true,
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              gradient: POSColors.primaryGradient,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: POSColors.primary.withValues(alpha: 0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.shopping_basket, color: Colors.white),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "${controller.cartCount} Item",
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        POSFormatter.formatCurrency(controller.total),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
                const Text(
                  "LIHAT KERANJANG",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white,
                  size: 14,
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
