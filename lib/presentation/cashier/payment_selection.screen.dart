import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/infrastructure/theme/widgets/pressable_scale.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/theme/utils/formatter.dart';

class _PaymentSelectionController extends GetxController {
  final double totalAmount;
  final selectedMethods = <PaymentMethod>[].obs;
  final amounts = <PaymentMethod, double>{}.obs;

  _PaymentSelectionController(this.totalAmount);

  double get currentTotal => amounts.values.fold(0.0, (a, b) => a + b);
  bool get isValid => (currentTotal - totalAmount).abs() < 0.01;

  void toggleMethod(PaymentMethod method) {
    if (selectedMethods.contains(method)) {
      selectedMethods.remove(method);
      amounts.remove(method);
    } else {
      // If no other methods selected, default to full amount
      if (selectedMethods.isEmpty) {
        amounts[method] = totalAmount;
      } else {
        // If some amount is already allocated, default to remainder
        double remainder = totalAmount - currentTotal;
        amounts[method] = remainder > 0 ? remainder : 0;
      }
      selectedMethods.add(method);
      showAmountDialog(method);
    }
  }

  void showAmountDialog(PaymentMethod method) {
    final textController = TextEditingController(
      text: amounts[method]?.toStringAsFixed(0) ?? '',
    );

    Get.dialog(
      Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            width: 400,
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(32),
              boxShadow: POSColors.softShadow,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Jumlah ${method.displayName}',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: POSColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 24),
                TextField(
                  controller: textController,
                  keyboardType: TextInputType.number,
                  autofocus: true,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: POSColors.primary,
                  ),
                  decoration: InputDecoration(
                    labelText: 'Masukkan Nominal (Rp)',
                    filled: true,
                    fillColor: POSColors.background,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                    prefixIcon: const Icon(Icons.payments_rounded),
                  ),
                ),
                const SizedBox(height: 24),
                // Quick options for Cash
                if (method == PaymentMethod.cash)
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    alignment: WrapAlignment.center,
                    children: [
                      _quickAmountButton(
                        'Uang Pas',
                        totalAmount,
                        textController,
                      ),
                      _quickAmountButton('50k', 50000, textController),
                      _quickAmountButton('100k', 100000, textController),
                      _quickAmountButton('200k', 200000, textController),
                    ],
                  ),
                const SizedBox(height: 32),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () {
                          // If it was just added and user cancels, remove it
                          if (amounts[method] == 0 ||
                              amounts[method] == totalAmount) {
                            // Only remove if it's the latest addition and they haven't explicitly set it
                          }
                          Get.back();
                        },
                        child: const Text('BATAL'),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          amounts[method] =
                              double.tryParse(textController.text) ?? 0;
                          Get.back();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: POSColors.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text('SIMPAN'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _quickAmountButton(
    String label,
    double amount,
    TextEditingController controller,
  ) {
    return ActionChip(
      label: Text(label),
      onPressed: () {
        controller.text = amount.toStringAsFixed(0);
        amounts.refresh(); // Ensure UI knows about potential change
      },
      backgroundColor: POSColors.primary.withValues(alpha: 0.1),
      labelStyle: const TextStyle(
        color: POSColors.primary,
        fontWeight: FontWeight.bold,
      ),
      side: BorderSide.none,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}

class PaymentSelectionScreen extends StatelessWidget {
  final double totalAmount;
  final Function(List<Payment>) onConfirm;

  const PaymentSelectionScreen({
    super.key,
    required this.totalAmount,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(_PaymentSelectionController(totalAmount));

    return Material(
      color: Colors.transparent,
      child: Container(
        width: 650, // Slightly wider for better grid
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(40),
          boxShadow: POSColors.softShadow,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: POSColors.primaryGradient,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.account_balance_wallet_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Metode Pembayaran',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                            color: POSColors.textPrimary,
                          ),
                        ),
                        Text(
                          'Selesaikan pesanan senilai ${POSFormatter.formatCurrency(totalAmount)}',
                          style: const TextStyle(
                            fontSize: 14,
                            color: POSColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.close_rounded),
                    style: IconButton.styleFrom(
                      backgroundColor: POSColors.background,
                      padding: const EdgeInsets.all(12),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Payment methods grid
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 3,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: 1.1,
                children: [
                  _buildPaymentCard(
                    controller,
                    PaymentMethod.cash,
                    Icons.money_rounded,
                  ),
                  _buildPaymentCard(
                    controller,
                    PaymentMethod.qris,
                    Icons.qr_code_rounded,
                  ),
                  _buildPaymentCard(
                    controller,
                    PaymentMethod.gopay,
                    Icons.account_balance_wallet,
                  ),
                  _buildPaymentCard(
                    controller,
                    PaymentMethod.ovo,
                    Icons.account_balance_wallet,
                  ),
                  _buildPaymentCard(
                    controller,
                    PaymentMethod.dana,
                    Icons.account_balance_wallet,
                  ),
                  _buildPaymentCard(
                    controller,
                    PaymentMethod.shopeepay,
                    Icons.account_balance_wallet,
                  ),
                  _buildPaymentCard(
                    controller,
                    PaymentMethod.debitCard,
                    Icons.credit_card_rounded,
                  ),
                  _buildPaymentCard(
                    controller,
                    PaymentMethod.creditCard,
                    Icons.credit_card_rounded,
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Selection Summary Area
              Obx(() {
                if (controller.selectedMethods.isEmpty) {
                  return Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: POSColors.background,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: POSColors.border,
                        style: BorderStyle.none,
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: POSColors.textSubtle,
                          size: 20,
                        ),
                        SizedBox(width: 12),
                        Text(
                          'Pilih satu atau lebih metode pembayaran',
                          style: TextStyle(color: POSColors.textSubtle),
                        ),
                      ],
                    ),
                  );
                }

                return Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: POSColors.background,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      ...controller.selectedMethods.map(
                        (method) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: POSColors.primary.withValues(
                                    alpha: 0.1,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(
                                  Icons.check_circle,
                                  size: 16,
                                  color: POSColors.primary,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: InkWell(
                                  onTap: () =>
                                      controller.showAmountDialog(method),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        method.displayName,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const Text(
                                        'Ketuk untuk ubah nominal',
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: POSColors.textSubtle,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Text(
                                POSFormatter.formatCurrency(
                                  controller.amounts[method] ?? 0,
                                ),
                                style: const TextStyle(
                                  color: POSColors.primary,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Divider(height: 32),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'TOTAL DIBAYAR',
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 14,
                              letterSpacing: 1,
                            ),
                          ),
                          Text(
                            POSFormatter.formatCurrency(
                              controller.currentTotal,
                            ),
                            style: const TextStyle(
                              color: POSColors.primary,
                              fontWeight: FontWeight.w900,
                              fontSize: 20,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 32),

              // Confirm button
              Obx(() {
                final isValid = controller.isValid;
                final remainder = totalAmount - controller.currentTotal;

                return PressableScale(
                  onTap: isValid
                      ? () {
                          final payments = controller.selectedMethods.map((
                            method,
                          ) {
                            return Payment(
                              id: DateTime.now().millisecondsSinceEpoch
                                  .toString(),
                              method: method,
                              amount: controller.amounts[method]!,
                              status: PaymentStatus.success,
                              timestamp: DateTime.now(),
                            );
                          }).toList();

                          HapticFeedback.heavyImpact();
                          onConfirm(payments);
                          Get.back();
                        }
                      : null,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    decoration: BoxDecoration(
                      gradient: isValid ? POSColors.primaryGradient : null,
                      color: isValid
                          ? null
                          : POSColors.textSubtle.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: isValid ? POSColors.softShadow : [],
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      isValid
                          ? 'KONFIRMASI PEMBAYARAN'
                          : remainder > 0
                          ? 'Kurang ${POSFormatter.formatCurrency(remainder)}'
                          : 'Kelebihan ${POSFormatter.formatCurrency(-remainder)}',
                      style: TextStyle(
                        color: isValid ? Colors.white : POSColors.textSecondary,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentCard(
    _PaymentSelectionController controller,
    PaymentMethod method,
    IconData icon,
  ) {
    return Obx(() {
      final isSelected = controller.selectedMethods.contains(method);

      return PressableScale(
        onTap: () => controller.toggleMethod(method),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: isSelected
                ? POSColors.primary.withValues(alpha: 0.05)
                : Colors.white,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: isSelected ? POSColors.primary : POSColors.border,
              width: 2,
            ),
            boxShadow: isSelected ? POSColors.softShadow : [],
          ),
          child: Stack(
            children: [
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      icon,
                      size: 32,
                      color: isSelected
                          ? POSColors.primary
                          : POSColors.textSecondary,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      method.displayName,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 13,
                        color: isSelected
                            ? POSColors.primary
                            : POSColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              if (isSelected)
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: POSColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check,
                      size: 12,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    });
  }
}
