import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/infrastructure/theme/widgets/pressable_scale.dart';
import 'package:dwior/infrastructure/theme/utils/responsive_helper.dart';

class LoyaltyConfigController extends GetxController {
  final pointValue = 1000.obs; // 1 point per 1000 IDR
  final minimumRedemption = 1000.obs;
  final expirationMonths = 12.obs;

  final tiers = [
    {
      'name': 'Bronze',
      'multiplier': 1.0,
      'minPoints': 0,
      'color': Colors.brown,
    },
    {
      'name': 'Silver',
      'multiplier': 1.2,
      'minPoints': 5000,
      'color': Colors.grey,
    },
    {
      'name': 'Gold',
      'multiplier': 1.5,
      'minPoints': 15000,
      'color': Colors.amber,
    },
    {
      'name': 'Platinum',
      'multiplier': 2.0,
      'minPoints': 50000,
      'color': Colors.indigo,
    },
  ].obs;

  void saveConfig() {
    Get.snackbar(
      "Berhasil",
      "Konfigurasi loyalitas telah diperbarui",
      backgroundColor: POSColors.success,
      colorText: Colors.white,
    );
  }
}

class LoyaltyConfigScreen extends StatelessWidget {
  const LoyaltyConfigScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoyaltyConfigController());
    final isMobile = ResponsiveHelper.isMobile(context);

    return Scaffold(
      backgroundColor: POSColors.background,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isMobile ? 20 : 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            const SizedBox(height: 32),
            _buildGeneralSettings(controller, context),
            const SizedBox(height: 32),
            _buildTierManagement(controller, context),
            const SizedBox(height: 48),
            _buildSaveButton(controller),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.amber.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(Icons.stars_rounded, color: Colors.amber, size: 28),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Program Loyalitas",
                style: TextStyle(
                  fontSize: isMobile ? 24 : 32,
                  fontWeight: FontWeight.w900,
                  color: POSColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "Atur perolehan poin dan tingkatan member",
                style: TextStyle(
                  color: POSColors.textSecondary,
                  fontSize: isMobile ? 12 : 16,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGeneralSettings(LoyaltyConfigController controller, BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);
    
    final children = [
      _buildConfigInput(
        "Nilai 1 Poin (IDR)",
        "Setiap transaksi Rp 1.000 = 1 Poin",
        Icons.monetization_on_rounded,
        "1,000",
      ),
      _buildConfigInput(
        "Min. Tukar Poin",
        "Minimal poin untuk klaim produk",
        Icons.redeem_rounded,
        "1,000",
      ),
      _buildConfigInput(
        "Masa Berlaku (Bulan)",
        "Poin akan hangus setelah X bulan",
        Icons.timer_rounded,
        "12",
      ),
    ];

    Widget settingsContent;
    if (isMobile) {
      settingsContent = Column(
        children: children.map((child) => Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: child,
        )).toList(),
      );
    } else {
      settingsContent = Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: children[0]),
          const SizedBox(width: 24),
          Expanded(child: children[1]),
          const SizedBox(width: 24),
          Expanded(child: children[2]),
        ],
      );
    }

    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: POSColors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "PENGATURAN UMUM",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.5,
              color: POSColors.textSubtle,
            ),
          ),
          const SizedBox(height: 24),
          settingsContent,
        ],
      ),
    );
  }

  Widget _buildConfigInput(
    String label,
    String sub,
    IconData icon,
    String val,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        Text(
          sub,
          style: const TextStyle(fontSize: 11, color: POSColors.textSecondary),
        ),
        const SizedBox(height: 12),
        TextField(
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: POSColors.primary, size: 20),
            hintText: val,
            filled: true,
            fillColor: POSColors.background,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTierManagement(LoyaltyConfigController controller, BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);

    Widget gridContent;
    if (isMobile) {
      gridContent = Obx(
        () => Column(
          children: controller.tiers.map((tier) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: _buildTierCard(tier),
            );
          }).toList(),
        ),
      );
    } else {
      gridContent = Obx(
        () => GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 24,
            mainAxisSpacing: 24,
            childAspectRatio: 2.5,
          ),
          itemCount: controller.tiers.length,
          itemBuilder: (context, index) {
            final tier = controller.tiers[index];
            return _buildTierCard(tier);
          },
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "MANAJEMEN TINGKATAN (TIERS)",
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.5,
            color: POSColors.textSubtle,
          ),
        ),
        const SizedBox(height: 16),
        gridContent,
      ],
    );
  }

  Widget _buildTierCard(Map<String, dynamic> tier) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: POSColors.softShadow,
        border: Border.all(
          color: (tier['color'] as Color).withValues(alpha: 0.1),
          width: 2,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: (tier['color'] as Color).withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.workspace_premium_rounded,
              color: tier['color'] as Color,
              size: 28,
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  tier['name'] as String,
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 18,
                  ),
                ),
                Text(
                  "Min. ${tier['minPoints']} Poin",
                  style: const TextStyle(
                    color: POSColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
                Text(
                  "Multiplier: ${tier['multiplier']}x",
                  style: TextStyle(
                    color: tier['color'] as Color,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.edit_rounded,
            color: POSColors.textSubtle,
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildSaveButton(LoyaltyConfigController controller) {
    return PressableScale(
      onTap: controller.saveConfig,
      child: Container(
        width: double.infinity,
        height: 60,
        decoration: BoxDecoration(
          gradient: POSColors.primaryGradient,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: POSColors.primary.withValues(alpha: 0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: const Text(
          "SIMPAN KONFIGURASI",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            letterSpacing: 1,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}

