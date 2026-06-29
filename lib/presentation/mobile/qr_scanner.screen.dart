import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:barcode_scan2/barcode_scan2.dart';

class QRScannerScreen extends StatelessWidget {
  const QRScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: POSColors.background,
      appBar: AppBar(
        title: const Text('QR Scanner'),
        backgroundColor: POSColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: POSColors.primary, width: 3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.qr_code_scanner,
                size: 100,
                color: POSColors.primary,
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () async {
                try {
                  var result = await BarcodeScanner.scan();
                  if (result.rawContent.isNotEmpty) {
                    Get.snackbar(
                      'Scanned',
                      result.rawContent,
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  }
                } catch (e) {
                  Get.snackbar(
                    'Error',
                    'Failed to scan QR code',
                    snackPosition: SnackPosition.BOTTOM,
                  );
                }
              },
              icon: const Icon(Icons.camera_alt),
              label: const Text('Scan QR Code'),
              style: ElevatedButton.styleFrom(
                backgroundColor: POSColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
