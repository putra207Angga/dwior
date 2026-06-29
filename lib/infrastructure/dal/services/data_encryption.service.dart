import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class DataEncryptionService extends GetxService {
  late final encrypt.Encrypter _encrypter;
  late final encrypt.IV _iv;

  @override
  void onInit() {
    super.onInit();
    _initEncryption();
  }

  void _initEncryption() {
    // A stable key for persistent data. In a real-world scenario,
    // this should be stored in a secure enclave like Keychain/Keystore.
    final key = encrypt.Key.fromUtf8('DW1OR_S3CUR3_P0S_K3Y_2026_@_GDM');
    _iv = encrypt.IV.fromUtf8('DW1OR_S3CUR3_IV#');
    _encrypter = encrypt.Encrypter(encrypt.AES(key));
  }

  String encryptData(String plainText) {
    try {
      final encrypted = _encrypter.encrypt(plainText, iv: _iv);
      return encrypted.base64;
    } catch (e) {
      debugPrint('Encryption error: $e');
      return plainText;
    }
  }

  String decryptData(String encryptedText) {
    try {
      final encrypted = encrypt.Encrypted.fromBase64(encryptedText);
      return _encrypter.decrypt(encrypted, iv: _iv);
    } catch (e) {
      debugPrint('Decryption error: $e');
      return encryptedText;
    }
  }

  Map<String, dynamic> encryptMap(Map<String, dynamic> data) {
    final encrypted = <String, dynamic>{};
    for (var entry in data.entries) {
      if (entry.value is String) {
        encrypted[entry.key] = encryptData(entry.value);
      } else {
        encrypted[entry.key] = entry.value;
      }
    }
    return encrypted;
  }

  Map<String, dynamic> decryptMap(Map<String, dynamic> data) {
    final decrypted = <String, dynamic>{};
    for (var entry in data.entries) {
      if (entry.value is String) {
        decrypted[entry.key] = decryptData(entry.value);
      } else {
        decrypted[entry.key] = entry.value;
      }
    }
    return decrypted;
  }
}
