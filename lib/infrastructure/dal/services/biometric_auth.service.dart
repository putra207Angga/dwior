import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';

class BiometricAuthService extends GetxService {
  final LocalAuthentication _localAuth = LocalAuthentication();

  final isBiometricAvailable = false.obs;
  final isBiometricEnabled = false.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    await _checkBiometricAvailability();
  }

  Future<void> _checkBiometricAvailability() async {
    try {
      final isAvailable = await _localAuth.canCheckBiometrics;
      final isDeviceSupported = await _localAuth.isDeviceSupported();
      isBiometricAvailable.value = isAvailable && isDeviceSupported;
    } catch (e) {
      debugPrint('Biometric error: $e');
      isBiometricAvailable.value = false;
    }
  }

  Future<bool> authenticate({required String reason}) async {
    if (!isBiometricAvailable.value) {
      return false;
    }

    try {
      return await _localAuth.authenticate(
        localizedReason: reason,
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );
    } catch (e) {
      // Authentication failed
      return false;
    }
  }

  Future<List<BiometricType>> getAvailableBiometrics() async {
    try {
      return await _localAuth.getAvailableBiometrics();
    } catch (e) {
      debugPrint('Biometric error: $e');
      return [];
    }
  }

  void enableBiometric() {
    isBiometricEnabled.value = true;
    // Save to local storage
  }

  void disableBiometric() {
    isBiometricEnabled.value = false;
    // Remove from local storage
  }
}
