import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/infrastructure/theme/widgets/pressable_scale.dart';
import 'package:dwior/presentation/admin/promotions/controllers/promo.controller.dart';
import 'package:dwior/presentation/admin/promotions/promo_form.screen.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/theme/utils/responsive_helper.dart';
import 'package:intl/intl.dart';

class PromoListScreen extends GetView<PromoController> {
  const PromoListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);

    return Container(
      color: POSColors.background,
      child: Padding(
        padding: EdgeInsets.all(isMobile ? 16 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: POSColors.accentGradient,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.local_offer_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Manajemen Promo',
                        style: TextStyle(
                          fontSize: isMobile ? 20 : 24,
                          fontWeight: FontWeight.bold,
                          color: POSColors.textPrimary,
                        ),
                      ),
                      Text(
                        'Kelola promo dan diskon untuk pelanggan',
                        style: TextStyle(
                          color: POSColors.textSecondary,
                          fontSize: isMobile ? 12 : 14,
                        ),
                      ),
                    ],
                  ),
                ),
                PressableScale(
                  onTap: () => _showPromoForm(const PromoFormScreen()),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 12 : 24,
                      vertical: isMobile ? 12 : 16,
                    ),
                    decoration: BoxDecoration(
                      gradient: POSColors.primaryGradient,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: POSColors.softShadow,
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.add_rounded, color: Colors.white),
                        if (!isMobile) ...[
                          const SizedBox(width: 8),
                          const Text(
                            'Buat Promo',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Filters
            Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: POSColors.border),
                    ),
                    child: TextField(
                      onChanged: (v) {
                        controller.searchQuery.value = v;
                        controller.filterPromos();
                      },
                      decoration: const InputDecoration(
                        hintText: 'Cari promo...',
                        prefixIcon: Icon(
                          Icons.search,
                          color: POSColors.primary,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Obx(
                  () => FilterChip(
                    label: const Text('Aktif Saja'),
                    selected: controller.showActiveOnly.value,
                    onSelected: (selected) {
                      controller.showActiveOnly.value = selected;
                      controller.filterPromos();
                    },
                    selectedColor: POSColors.primary.withValues(alpha: 0.2),
                    checkmarkColor: POSColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Promo List
            Expanded(
              child: Obx(() {
                if (controller.filteredPromos.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.local_offer_outlined,
                          size: 64,
                          color: POSColors.textSubtle,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Belum ada promo',
                          style: TextStyle(
                            fontSize: 18,
                            color: POSColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                if (isMobile) {
                  return ListView.builder(
                    itemCount: controller.filteredPromos.length,
                    itemBuilder: (context, index) {
                      final promo = controller.filteredPromos[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _buildPromoCard(promo),
                      );
                    },
                  );
                }

                return GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.8,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: controller.filteredPromos.length,
                  itemBuilder: (context, index) {
                    final promo = controller.filteredPromos[index];
                    return _buildPromoCard(promo);
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPromoCard(Promo promo) {
    final isExpired = DateTime.now().isAfter(promo.endDate);
    final daysLeft = promo.endDate.difference(DateTime.now()).inDays;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: POSColors.softShadow,
        border: Border.all(
          color: promo.isActive
              ? POSColors.primary.withValues(alpha: 0.3)
              : POSColors.border,
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _getPromoTypeColor(
                      promo.type,
                    ).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    promo.type.displayName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: _getPromoTypeColor(promo.type),
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Switch(
                value: promo.isActive,
                onChanged: (value) {
                  HapticFeedback.lightImpact();
                  controller.togglePromoStatus(promo);
                },
                activeThumbColor: POSColors.primary,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            promo.name,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: POSColors.textPrimary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          if (promo.description != null)
            Text(
              promo.description!,
              style: const TextStyle(
                fontSize: 13,
                color: POSColors.textSecondary,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(
                isExpired ? Icons.event_busy : Icons.event_available,
                size: 16,
                color: isExpired ? POSColors.error : POSColors.success,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  isExpired
                      ? 'Berakhir ${DateFormat('dd MMM').format(promo.endDate)}'
                      : '$daysLeft hari lagi',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    color: isExpired
                        ? POSColors.error
                        : POSColors.textSecondary,
                  ),
                ),
              ),
              if (promo.maxUsage != null) ...[
                const SizedBox(width: 8),
                Text(
                  '${promo.currentUsage}/${promo.maxUsage}',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: POSColors.primary,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: PressableScale(
                  onTap: () => _showPromoForm(PromoFormScreen(promo: promo)),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: POSColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      'Edit',
                      style: TextStyle(
                        color: POSColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              PressableScale(
                onTap: () {
                  Get.defaultDialog(
                    title: 'Hapus Promo?',
                    middleText: 'Promo "${promo.name}" akan dihapus permanen.',
                    textConfirm: 'Hapus',
                    textCancel: 'Batal',
                    confirmTextColor: Colors.white,
                    onConfirm: () {
                      controller.deletePromo(promo);
                      Get.back();
                    },
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: POSColors.error.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.delete_outline,
                    color: POSColors.error,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showPromoForm(Widget form) {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 60, vertical: 40),
        child: Container(
          width: 800,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 30,
                offset: const Offset(0, 15),
              ),
            ],
          ),
          child: form,
        ),
      ),
      transitionCurve: Curves.easeOutQuint,
      transitionDuration: const Duration(milliseconds: 600),
    );
  }

  Color _getPromoTypeColor(PromoType type) {
    switch (type) {
      case PromoType.percentage:
        return POSColors.primary;
      case PromoType.fixedAmount:
        return POSColors.accentBlue;
      case PromoType.buyOneGetOne:
        return POSColors.accentOrange;
      case PromoType.bundle:
        return const Color(0xFF9C27B0);
      case PromoType.happyHour:
        return const Color(0xFFFF5722);
    }
  }
}
