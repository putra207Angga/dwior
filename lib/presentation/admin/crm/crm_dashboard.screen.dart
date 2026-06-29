import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/presentation/admin/controllers/admin.controller.dart';
import 'package:dwior/presentation/admin/widgets/sales_chart.dart';
import 'package:dwior/infrastructure/theme/widgets/pressable_scale.dart';

class CRMDashboardScreen extends GetView<AdminController> {
  const CRMDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;
    return SingleChildScrollView(
      padding: EdgeInsets.all(isMobile ? 20 : 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          const SizedBox(height: 32),
          _buildSegmentationCards(context),
          const SizedBox(height: 48),
          if (isMobile) ...[
            _buildSectionHeader(
              "Pertumbuhan Anggota",
              "Tren akuisisi pelanggan baru",
            ),
            const SizedBox(height: 24),
            _buildGrowthChart(),
            const SizedBox(height: 48),
            _buildSectionHeader(
              "Distribusi Loyalitas",
              "Berdasarkan Tier Member",
            ),
            const SizedBox(height: 24),
            _buildTierDistribution(),
          ] else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionHeader(
                        "Pertumbuhan Anggota",
                        "Tren akuisisi pelanggan baru",
                      ),
                      const SizedBox(height: 24),
                      _buildGrowthChart(),
                    ],
                  ),
                ),
                const SizedBox(width: 32),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionHeader(
                        "Distribusi Loyalitas",
                        "Berdasarkan Tier Member",
                      ),
                      const SizedBox(height: 24),
                      _buildTierDistribution(),
                    ],
                  ),
                ),
              ],
            ),
          const SizedBox(height: 48),
          _buildSectionHeader(
            "Pelanggan Perlu Perhatian",
            "Risiko Churn (Tidak aktif > 30 hari)",
          ),
          const SizedBox(height: 24),
          _buildAtRiskList(),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;
    return Row(
      children: [
        Container(
          width: isMobile ? 44 : 56,
          height: isMobile ? 44 : 56,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(isMobile ? 12 : 16),
            boxShadow: POSColors.softShadow,
            image: const DecorationImage(
              image: AssetImage('assets/images/logo_dwior.jpg'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "CRM Pelanggan",
                style: TextStyle(
                  fontSize: isMobile ? 24 : 32,
                  fontWeight: FontWeight.w900,
                  color: POSColors.textPrimary,
                ),
              ),
              Text(
                "Manajemen hubungan dan retensi pelanggan",
                style: TextStyle(
                  color: POSColors.textSecondary,
                  fontSize: isMobile ? 12 : 16,
                ),
              ),
            ],
          ),
        ),
        if (!isMobile) ...[
          const SizedBox(width: 24),
          // Premium Profile Section
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: POSColors.softShadow,
            ),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      "LOKASI AKTIF",
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w900,
                        color: POSColors.textSubtle,
                        letterSpacing: 1,
                      ),
                    ),
                    Text(
                      "DWIOR CENTRAL",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                        color: POSColors.primary.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 16),
                Container(width: 1, height: 32, color: POSColors.border),
                const SizedBox(width: 16),
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: POSColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: POSColors.primary.withValues(alpha: 0.1),
                    ),
                  ),
                  child: const Icon(
                    Icons.store_rounded,
                    color: POSColors.primary,
                    size: 24,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSegmentationCards(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;
    if (isMobile) {
      return Column(
        children: [
          Row(
            children: [
              _buildSegmentCard(
                context,
                "Champions",
                controller.championCount.toString(),
                Icons.workspace_premium_rounded,
                Colors.amber,
                "Top customer",
              ),
              const SizedBox(width: 16),
              _buildSegmentCard(
                context,
                "Loyalists",
                controller.loyalistCount.toString(),
                Icons.favorite_rounded,
                Colors.pink,
                "Regulars",
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildSegmentCard(
                context,
                "At Risk",
                controller.atRiskCount.toString(),
                Icons.warning_amber_rounded,
                Colors.orange,
                "Churn risk",
              ),
              const SizedBox(width: 16),
              _buildSegmentCard(
                context,
                "Hibernating",
                controller.hibernatingCount.toString(),
                Icons.bedtime_rounded,
                Colors.grey,
                "Inactive",
              ),
            ],
          ),
        ],
      );
    }
    return Row(
      children: [
        _buildSegmentCard(
          context,
          "Champions",
          controller.championCount.toString(),
          Icons.workspace_premium_rounded,
          Colors.amber,
          "Pelanggan terbaik Anda",
        ),
        const SizedBox(width: 24),
        _buildSegmentCard(
          context,
          "Loyalists",
          controller.loyalistCount.toString(),
          Icons.favorite_rounded,
          Colors.pink,
          "Belanja reguler & sering",
        ),
        const SizedBox(width: 24),
        _buildSegmentCard(
          context,
          "At Risk",
          controller.atRiskCount.toString(),
          Icons.warning_amber_rounded,
          Colors.orange,
          "Mulai jarang berkunjung",
        ),
        const SizedBox(width: 24),
        _buildSegmentCard(
          context,
          "Hibernating",
          controller.hibernatingCount.toString(),
          Icons.bedtime_rounded,
          Colors.grey,
          "Sudah lama tidak aktif",
        ),
      ],
    );
  }

  Widget _buildSegmentCard(
    BuildContext context,
    String title,
    String count,
    IconData icon,
    Color color,
    String sub,
  ) {
    final isMobile = MediaQuery.of(context).size.width < 900;
    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              Text(
                count,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: POSColors.textPrimary,
            ),
          ),
          Text(
            sub,
            style: const TextStyle(
              fontSize: 12,
              color: POSColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGrowthChart() {
    return Container(
      height: 300,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: POSColors.softShadow,
      ),
      child: SalesChart(
        data: controller.customerGrowth.map((e) => e.toDouble()).toList(),
      ),
    );
  }

  Widget _buildTierDistribution() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: POSColors.softShadow,
      ),
      child: Column(
        children: [
          _buildTierRow("Platinum", 15, POSColors.accentBlue),
          const SizedBox(height: 16),
          _buildTierRow("Gold", 35, Colors.amber),
          const SizedBox(height: 16),
          _buildTierRow("Silver", 30, Colors.blueGrey),
          const SizedBox(height: 16),
          _buildTierRow("Bronze", 20, Colors.brown),
        ],
      ),
    );
  }

  Widget _buildTierRow(String label, int value, Color color) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text("$value%"),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: value / 100,
          backgroundColor: color.withValues(alpha: 0.1),
          valueColor: AlwaysStoppedAnimation<Color>(color),
          borderRadius: BorderRadius.circular(4),
          minHeight: 8,
        ),
      ],
    );
  }

  Widget _buildAtRiskList() {
    final atRiskCustomers = controller.customers
        .where((c) => c.customerSegment == "At Risk")
        .toList();

    if (atRiskCustomers.isEmpty) {
      return Container(
        height: 100,
        alignment: Alignment.center,
        child: const Text(
          "Tidak ada pelanggan dalam kategori risiko saat ini.",
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: POSColors.softShadow,
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.all(24),
        itemCount: atRiskCustomers.length,
        separatorBuilder: (_, index) => const Divider(height: 32),
        itemBuilder: (context, index) {
          final customer = atRiskCustomers[index];
          return Row(
            children: [
              CircleAvatar(
                backgroundColor: POSColors.error.withValues(alpha: 0.1),
                child: Text(
                  customer.name[0],
                  style: const TextStyle(color: POSColors.error),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      customer.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "Terakhir berkunjung ${customer.recencyInDays} hari yang lalu",
                      style: const TextStyle(
                        fontSize: 12,
                        color: POSColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              PressableScale(
                onTap: () {},
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: POSColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    "Hubungi WhatsApp",
                    style: TextStyle(
                      color: POSColors.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Text(
          subtitle,
          style: const TextStyle(color: POSColors.textSecondary, fontSize: 12),
        ),
      ],
    );
  }
}
