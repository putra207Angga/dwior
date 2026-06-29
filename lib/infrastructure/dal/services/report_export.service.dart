import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:excel/excel.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class ReportExportService extends GetxService {
  // Export to Excel
  Future<String?> exportToExcel({
    required String reportName,
    required List<String> headers,
    required List<List<dynamic>> data,
  }) async {
    try {
      final excel = Excel.createExcel();
      final sheet = excel['Report'];

      // Add headers
      for (var i = 0; i < headers.length; i++) {
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0))
          ..value = headers[i] as CellValue?
          ..cellStyle = CellStyle(
            bold: true,
            backgroundColorHex: ExcelColor.fromHexString('#1976D2'),
            fontColorHex: ExcelColor.fromHexString('#FFFFFF'),
          );
      }

      // Add data
      for (var rowIndex = 0; rowIndex < data.length; rowIndex++) {
        for (var colIndex = 0; colIndex < data[rowIndex].length; colIndex++) {
          sheet
                  .cell(
                    CellIndex.indexByColumnRow(
                      columnIndex: colIndex,
                      rowIndex: rowIndex + 1,
                    ),
                  )
                  .value =
              data[rowIndex][colIndex] as CellValue?;
        }
      }

      // Save file
      final directory = await getApplicationDocumentsDirectory();
      final filePath = '${directory.path}/$reportName.xlsx';
      final file = File(filePath);
      await file.writeAsBytes(excel.encode()!);

      return filePath;
    } catch (e) {
      debugPrint('Excel export error: $e');
      return null;
    }
  }

  // Export to PDF
  Future<String?> exportToPDF({
    required String reportName,
    required String title,
    required List<String> headers,
    required List<List<dynamic>> data,
  }) async {
    try {
      final pdf = pw.Document();

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (context) {
            return pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  title,
                  style: pw.TextStyle(
                    fontSize: 24,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 20),
                pw.TableHelper.fromTextArray(
                  headers: headers,
                  data: data,
                  headerStyle: pw.TextStyle(
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.white,
                  ),
                  headerDecoration: const pw.BoxDecoration(
                    color: PdfColors.blue,
                  ),
                  cellAlignment: pw.Alignment.centerLeft,
                  cellPadding: const pw.EdgeInsets.all(8),
                ),
              ],
            );
          },
        ),
      );

      // Save file
      final directory = await getApplicationDocumentsDirectory();
      final filePath = '${directory.path}/$reportName.pdf';
      final file = File(filePath);
      await file.writeAsBytes(await pdf.save());

      return filePath;
    } catch (e) {
      debugPrint('PDF export error: $e');
      return null;
    }
  }

  // Generate sales report
  Future<String?> exportSalesReport({
    required DateTime startDate,
    required DateTime endDate,
    required String format, // 'excel' or 'pdf'
  }) async {
    // Mock data - replace with actual data
    final headers = ['Date', 'Order ID', 'Customer', 'Amount', 'Payment'];
    final data = [
      ['2026-02-01', 'ORD001', 'John Doe', 'Rp 150,000', 'Cash'],
      ['2026-02-01', 'ORD002', 'Jane Smith', 'Rp 200,000', 'Card'],
      ['2026-02-02', 'ORD003', 'Bob Johnson', 'Rp 175,000', 'QRIS'],
    ];

    if (format == 'excel') {
      return exportToExcel(
        reportName: 'Sales_Report_${DateTime.now().millisecondsSinceEpoch}',
        headers: headers,
        data: data,
      );
    } else {
      return exportToPDF(
        reportName: 'Sales_Report_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Sales Report',
        headers: headers,
        data: data,
      );
    }
  }
}
