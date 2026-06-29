import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/presentation/auth/controllers/login.controller.dart';
import 'package:dwior/infrastructure/theme/widgets/pressable_scale.dart';
import 'package:dwior/infrastructure/theme/utils/responsive_helper.dart';

class LoginScreen extends GetView<LoginController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = ResponsiveHelper.isMobile(context);

          return Stack(
            children: [
              // Background Gradient & Shapes
              _buildPremiumBackground(),

              Center(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(vertical: isMobile ? 24 : 48),
                  child: Container(
                    width: isMobile
                        ? MediaQuery.of(context).size.width - 32
                        : 950,
                    constraints: BoxConstraints(
                      minHeight: isMobile ? 500 : 600,
                    ),
                    margin: EdgeInsets.symmetric(
                      horizontal: isMobile ? 16 : 32,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(isMobile ? 24 : 40),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.2),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.4),
                          blurRadius: isMobile ? 30 : 60,
                          offset: Offset(0, isMobile ? 15 : 30),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(isMobile ? 24 : 40),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
                        child: isMobile
                            ? Column(
                                children: [
                                  _buildMobileBrandingHeader(),
                                  _buildLoginSide(isMobile: true),
                                ],
                              )
                            : IntrinsicHeight(
                                child: Row(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: _buildBrandingSide(),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: _buildLoginSide(isMobile: false),
                                    ),
                                  ],
                                ),
                              ),
                      ),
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

  Widget _buildPremiumBackground() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF0F172A), // Slate 900
            Color(0xFF1E293B), // Slate 800
            Color(0xFF020617), // Deepest Navy
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -100,
            right: -100,
            child: _buildBlob(600, POSColors.primary.withValues(alpha: 0.15)),
          ),
          Positioned(
            bottom: -150,
            left: -150,
            child: _buildBlob(500, POSColors.accentBlue.withValues(alpha: 0.1)),
          ),
        ],
      ),
    );
  }

  Widget _buildBlob(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [color, color.withValues(alpha: 0)]),
      ),
    );
  }

  // Mobile-only compact branding header
  Widget _buildMobileBrandingHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      color: Colors.white.withValues(alpha: 0.05),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: POSColors.primary.withValues(alpha: 0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const Icon(
              Icons.account_balance_rounded,
              color: POSColors.primary,
              size: 32,
            ),
          ),
          const SizedBox(width: 16),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "DWIOR",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  letterSpacing: 1.5,
                ),
              ),
              Text(
                "Enterprise Management",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white70,
                  letterSpacing: 0.5,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBrandingSide() {
    return Container(
      padding: const EdgeInsets.all(48),
      color: Colors.white.withValues(alpha: 0.05),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: POSColors.primary.withValues(alpha: 0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: const Icon(
              Icons.account_balance_rounded,
              color: POSColors.primary,
              size: 48,
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            "DWIOR",
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: 2,
            ),
          ),
          const Text(
            "Enterprise Management",
            style: TextStyle(
              fontSize: 18,
              color: Colors.white70,
              letterSpacing: 1,
              fontWeight: FontWeight.w300,
            ),
          ),
          const SizedBox(height: 48),
          _buildFeatureItem(Icons.verified_rounded, "Advanced POS Engine"),
          _buildFeatureItem(Icons.analytics_rounded, "Real-time Analytics"),
          _buildFeatureItem(Icons.inventory_2_rounded, "Precision Inventory"),
          const Spacer(),
          const Text(
            "v2.1.0 Build Stable",
            style: TextStyle(color: Colors.white30, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(IconData icon, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Icon(icon, color: POSColors.primary, size: 20),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginSide({required bool isMobile}) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 24 : 40),
      color: Colors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Login Akses",
            style: TextStyle(
              fontSize: isMobile ? 24 : 32,
              fontWeight: FontWeight.w900,
              color: POSColors.textPrimary,
              letterSpacing: -0.5,
            ),
          ),
          SizedBox(height: isMobile ? 6 : 8),
          Text(
            "Kelola bisnis Anda dengan efisiensi tinggi",
            style: TextStyle(
              color: POSColors.textSecondary,
              fontSize: isMobile ? 12 : 13,
            ),
          ),
          SizedBox(height: isMobile ? 24 : 32),
          // Role Selector
          const Text(
            "PILIH PERAN",
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 2,
              color: POSColors.textSubtle,
            ),
          ),
          SizedBox(height: isMobile ? 8 : 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildRoleChip(
                Icons.admin_panel_settings_rounded,
                "Admin",
                UserRole.admin,
                isMobile: isMobile,
              ),
              _buildRoleChip(
                Icons.point_of_sale_rounded,
                "Kasir",
                UserRole.cashier,
                isMobile: isMobile,
              ),
              _buildRoleChip(
                Icons.restaurant_menu_rounded,
                "Dapur",
                UserRole.chef,
                isMobile: isMobile,
              ),
            ],
          ),
          SizedBox(height: isMobile ? 16 : 24),

          _buildInputField(
            controller: controller.emailController,
            label: "Email Penanggung Jawab",
            icon: Icons.alternate_email_rounded,
            hint: "example@company.com",
            isMobile: isMobile,
          ),
          SizedBox(height: isMobile ? 12 : 16),
          _buildInputField(
            controller: controller.passwordController,
            label: "Kata Sandi",
            icon: Icons.lock_outline_rounded,
            hint: "••••••••",
            isPassword: true,
            isMobile: isMobile,
          ),
          SizedBox(height: isMobile ? 24 : 32),

          Obx(
            () => PressableScale(
              onTap: controller.isLoading.value
                  ? null
                  : () => controller.loginRequest(),
              child: Container(
                width: double.infinity,
                height: isMobile ? 50 : 56,
                decoration: BoxDecoration(
                  gradient: POSColors.primaryGradient,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: POSColors.primary.withValues(alpha: 0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: controller.isLoading.value
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "MASUK KE DASHBOARD",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.5,
                          fontSize: 14,
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoleChip(
    IconData icon,
    String label,
    UserRole role, {
    required bool isMobile,
  }) {
    return Obx(() {
      final isSelected = controller.selectedRole.value == role;
      return Expanded(
        child: GestureDetector(
          onTap: () => controller.selectRole(role),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: EdgeInsets.symmetric(horizontal: isMobile ? 2 : 4),
            padding: EdgeInsets.symmetric(vertical: isMobile ? 10 : 12),
            decoration: BoxDecoration(
              color: isSelected
                  ? POSColors.primary.withValues(alpha: 0.1)
                  : POSColors.background,
              borderRadius: BorderRadius.circular(isMobile ? 10 : 12),
              border: Border.all(
                color: isSelected ? POSColors.primary : Colors.transparent,
                width: 2,
              ),
            ),
            child: Column(
              children: [
                Icon(
                  icon,
                  size: isMobile ? 18 : 20,
                  color: isSelected
                      ? POSColors.primary
                      : POSColors.textSecondary,
                ),
                SizedBox(height: isMobile ? 3 : 4),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: isMobile ? 9 : 10,
                    fontWeight: FontWeight.w900,
                    color: isSelected
                        ? POSColors.primary
                        : POSColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String hint,
    required bool isMobile,
    bool isPassword = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w900,
            letterSpacing: 1,
            color: POSColors.textSubtle,
          ),
        ),
        SizedBox(height: isMobile ? 6 : 8),
        Container(
          height: isMobile ? 50 : 56,
          decoration: BoxDecoration(
            color: POSColors.background,
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            controller: controller,
            obscureText: isPassword && this.controller.obscureText.value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(
                color: POSColors.textSubtle,
                fontWeight: FontWeight.normal,
              ),
              prefixIcon: Icon(icon, color: POSColors.primary, size: 20),
              suffixIcon: isPassword
                  ? Obx(
                      () => IconButton(
                        icon: Icon(
                          this.controller.obscureText.value
                              ? Icons.visibility_off
                              : Icons.visibility,
                          size: 20,
                        ),
                        onPressed: this.controller.togglePasswordVisibility,
                      ),
                    )
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
