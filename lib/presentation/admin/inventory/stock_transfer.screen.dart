import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/infrastructure/theme/widgets/pressable_scale.dart';
import 'package:intl/intl.dart';

class StockTransferController extends GetxController {
  final transfers = <StockTransfer>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadTransfers();
  }

  void _loadTransfers() {
    transfers.value = [
      StockTransfer(
        id: 'ST001',
        fromBranchId: '1',
        fromBranchName: 'DWIOR Central',
        toBranchId: '2',
        toBranchName: 'DWIOR Selatan',
        items: [
          TransferItem(
            productId: '1',
            productName: 'Nasi Putih',
            requestedQuantity: 20,
            unit: 'kg',
          ),
          TransferItem(
            productId: '2',
            productName: 'Ayam Fillet',
            requestedQuantity: 10,
            unit: 'kg',
          ),
        ],
        status: TransferStatus.pending,
        requestedBy: 'Admin',
        notes: 'Stok menipis di cabang selatan',
      ),
      StockTransfer(
        id: 'ST002',
        fromBranchId: '1',
        fromBranchName: 'DWIOR Central',
        toBranchId: '3',
        toBranchName: 'DWIOR Barat',
        items: [
          TransferItem(
            productId: '3',
            productName: 'Mie Kuning',
            requestedQuantity: 15,
            sentQuantity: 15,
            receivedQuantity: 15,
            unit: 'kg',
          ),
        ],
        status: TransferStatus.received,
        requestedBy: 'Manager',
        sentDate: DateTime.now().subtract(const Duration(days: 1)),
        receivedDate: DateTime.now(),
      ),
    ];
  }

  void approveTransfer(StockTransfer transfer) {
    final index = transfers.indexWhere((t) => t.id == transfer.id);
    if (index != -1) {
      transfer.status = TransferStatus.approved;
      transfers[index] = transfer;
      transfers.refresh();
      Get.snackbar('Berhasil!', 'Transfer disetujui');
    }
  }

  void sendTransfer(StockTransfer transfer) {
    final index = transfers.indexWhere((t) => t.id == transfer.id);
    if (index != -1) {
      transfer.status = TransferStatus.sent;
      transfer.sentDate = DateTime.now();
      for (var item in transfer.items) {
        item.sentQuantity = item.requestedQuantity;
      }
      transfers[index] = transfer;
      transfers.refresh();
      Get.snackbar('Berhasil!', 'Transfer dikirim');
    }
  }

  void receiveTransfer(StockTransfer transfer) {
    final index = transfers.indexWhere((t) => t.id == transfer.id);
    if (index != -1) {
      transfer.status = TransferStatus.received;
      transfer.receivedDate = DateTime.now();
      for (var item in transfer.items) {
        item.receivedQuantity = item.sentQuantity ?? item.requestedQuantity;
      }
      transfers[index] = transfer;
      transfers.refresh();
      Get.snackbar('Berhasil!', 'Transfer diterima');
    }
  }
}

class StockTransferScreen extends GetView<StockTransferController> {
  const StockTransferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: POSColors.background,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(child: Obx(() => _buildTransferList())),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: POSColors.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'Request Transfer',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: POSColors.softShadow,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: POSColors.primaryGradient,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.swap_horiz, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Stock Transfer',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: POSColors.textPrimary,
                  ),
                ),
                Obx(
                  () => Text(
                    '${controller.transfers.length} transfer',
                    style: const TextStyle(
                      fontSize: 14,
                      color: POSColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransferList() {
    if (controller.transfers.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.swap_horiz, size: 80, color: POSColors.textSubtle),
            const SizedBox(height: 16),
            const Text(
              'Belum ada transfer',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: POSColors.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(24),
      itemCount: controller.transfers.length,
      itemBuilder: (context, index) =>
          _buildTransferCard(controller.transfers[index]),
    );
  }

  Widget _buildTransferCard(StockTransfer transfer) {
    final dateFormatter = DateFormat('dd MMM yyyy, HH:mm');

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _getStatusColor(transfer.status).withValues(alpha: 0.3),
            width: 2,
          ),
          boxShadow: POSColors.softShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        transfer.id,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: POSColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            Icons.store,
                            size: 14,
                            color: POSColors.textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            transfer.fromBranchName,
                            style: const TextStyle(
                              fontSize: 12,
                              color: POSColors.textPrimary,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(
                            Icons.arrow_forward,
                            size: 14,
                            color: POSColors.textSecondary,
                          ),
                          const SizedBox(width: 8),
                          const Icon(
                            Icons.store,
                            size: 14,
                            color: POSColors.textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            transfer.toBranchName,
                            style: const TextStyle(
                              fontSize: 12,
                              color: POSColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _getStatusColor(
                      transfer.status,
                    ).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    transfer.status.displayName,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: _getStatusColor(transfer.status),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 12),
            const Text(
              'Items:',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: POSColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            ...transfer.items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: POSColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        item.productName,
                        style: const TextStyle(
                          fontSize: 13,
                          color: POSColors.textPrimary,
                        ),
                      ),
                    ),
                    Text(
                      '${item.requestedQuantity} ${item.unit}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: POSColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(
                  Icons.person,
                  size: 14,
                  color: POSColors.textSecondary,
                ),
                const SizedBox(width: 4),
                Text(
                  'Requested by: ${transfer.requestedBy}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: POSColors.textSecondary,
                  ),
                ),
                const SizedBox(width: 16),
                const Icon(
                  Icons.calendar_today,
                  size: 14,
                  color: POSColors.textSecondary,
                ),
                const SizedBox(width: 4),
                Text(
                  dateFormatter.format(transfer.requestDate),
                  style: const TextStyle(
                    fontSize: 12,
                    color: POSColors.textSecondary,
                  ),
                ),
              ],
            ),
            if (transfer.notes != null) ...[
              const SizedBox(height: 8),
              Text(
                'Note: ${transfer.notes}',
                style: const TextStyle(
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                  color: POSColors.textSubtle,
                ),
              ),
            ],
            const SizedBox(height: 16),
            _buildActionButtons(transfer),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(StockTransfer transfer) {
    switch (transfer.status) {
      case TransferStatus.pending:
        return Row(
          children: [
            Expanded(
              child: PressableScale(
                onTap: () => controller.approveTransfer(transfer),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    gradient: POSColors.primaryGradient,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'Approve',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      case TransferStatus.approved:
        return Row(
          children: [
            Expanded(
              child: PressableScale(
                onTap: () => controller.sendTransfer(transfer),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: POSColors.warning,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'Send',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      case TransferStatus.sent:
        return Row(
          children: [
            Expanded(
              child: PressableScale(
                onTap: () => controller.receiveTransfer(transfer),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: POSColors.success,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'Receive',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Color _getStatusColor(TransferStatus status) {
    switch (status) {
      case TransferStatus.pending:
        return POSColors.warning;
      case TransferStatus.approved:
        return POSColors.primary;
      case TransferStatus.sent:
        return const Color(0xFF2196F3);
      case TransferStatus.received:
        return POSColors.success;
      case TransferStatus.cancelled:
        return POSColors.error;
    }
  }
}
