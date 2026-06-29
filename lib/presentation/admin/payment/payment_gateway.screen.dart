import 'package:flutter/material.dart';

import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:qr_flutter/qr_flutter.dart';

class PaymentGatewayScreen extends StatelessWidget {
  const PaymentGatewayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: POSColors.background,
      appBar: AppBar(
        title: const Text('Payment Gateway'),
        backgroundColor: Colors.white,
        foregroundColor: POSColors.textPrimary,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildPaymentMethods(),
            const SizedBox(height: 24),
            _buildQRISSection(),
            const SizedBox(height: 24),
            _buildEWalletSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethods() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: POSColors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Payment Methods',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: POSColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          _buildPaymentOption('QRIS', Icons.qr_code, POSColors.primary),
          const SizedBox(height: 12),
          _buildPaymentOption(
            'GoPay',
            Icons.account_balance_wallet,
            const Color(0xFF00AA13),
          ),
          const SizedBox(height: 12),
          _buildPaymentOption(
            'OVO',
            Icons.account_balance_wallet,
            const Color(0xFF4C3494),
          ),
          const SizedBox(height: 12),
          _buildPaymentOption(
            'Dana',
            Icons.account_balance_wallet,
            const Color(0xFF118EEA),
          ),
          const SizedBox(height: 12),
          _buildPaymentOption(
            'Credit Card',
            Icons.credit_card,
            POSColors.warning,
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentOption(String name, IconData icon, Color color) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(width: 16),
            Text(
              name,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const Spacer(),
            Icon(Icons.arrow_forward_ios, color: color, size: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildQRISSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: POSColors.softShadow,
      ),
      child: Column(
        children: [
          const Text(
            'QRIS Payment',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: POSColors.textPrimary,
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: POSColors.primary, width: 2),
            ),
            child: QrImageView(
              data: 'https://qris.id/payment/12345',
              version: QrVersions.auto,
              size: 200,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Scan to Pay',
            style: TextStyle(fontSize: 14, color: POSColors.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildEWalletSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: POSColors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'E-Wallet Integration',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: POSColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Connected e-wallets will appear here',
            style: TextStyle(fontSize: 14, color: POSColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
