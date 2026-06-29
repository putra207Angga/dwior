import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/infrastructure/theme/widgets/pressable_scale.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/theme/utils/responsive_helper.dart';

class ResourceManagementController extends GetxController {
  final resources = <ResourceModel>[].obs;
  final selectedResource = Rx<ResourceModel?>(null);

  @override
  void onInit() {
    super.onInit();
    _initializeResources();
  }

  void _initializeResources() {
    // Mock data - in production, load from Hive
    resources.value = List.generate(12, (index) {
      final unitNum = index + 1;
      return ResourceModel(
        id: 'res_$unitNum',
        name: 'Unit $unitNum',
        capacity: (unitNum % 3) == 0 ? 6 : (unitNum % 2 == 0 ? 4 : 2),
        status: _getRandomStatus(unitNum),
        positionX: (index % 4) * 150.0,
        positionY: (index ~/ 4) * 150.0,
        type: index < 6 ? "Meja" : "Ruangan",
      );
    });
  }

  ResourceStatus _getRandomStatus(int num) {
    if (num % 5 == 0) return ResourceStatus.maintenance;
    if (num % 3 == 0) return ResourceStatus.occupied;
    if (num % 7 == 0) return ResourceStatus.reserved;
    return ResourceStatus.available;
  }

  void updateResourceStatus(ResourceModel resource, ResourceStatus newStatus) {
    resource.status = newStatus;
    resources.refresh();
    HapticFeedback.mediumImpact();
  }

  void assignOrder(ResourceModel resource, String orderId) {
    resource.occupy(orderId);
    resources.refresh();
  }

  void releaseResource(ResourceModel resource) {
    resource.release();
    resources.refresh();
  }

  int get availableCount =>
      resources.where((t) => t.status == ResourceStatus.available).length;
  int get occupiedCount =>
      resources.where((t) => t.status == ResourceStatus.occupied).length;
  int get reservedCount =>
      resources.where((t) => t.status == ResourceStatus.reserved).length;
}

class ResourceManagementScreen extends GetView<ResourceManagementController> {
  const ResourceManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize controller if not exists (usually done via binding)
    if (!Get.isRegistered<ResourceManagementController>()) {
      Get.put(ResourceManagementController());
    }

    final isMobile = ResponsiveHelper.isMobile(context);

    return Scaffold(
      backgroundColor: POSColors.background,
      body: Padding(
        padding: EdgeInsets.all(isMobile ? 16 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            if (isMobile) ...[
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          gradient: POSColors.primaryGradient,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.grid_view_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Aset & Unit',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: POSColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildLegenda(isMobile: true),
                ],
              )
            ] else ...[
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: POSColors.primaryGradient,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.grid_view_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Aset & Unit',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: POSColors.textPrimary,
                          ),
                        ),
                        Text(
                          'Kelola ketersediaan meja, ruangan, atau unit lainnya',
                          style: TextStyle(
                            fontSize: 14,
                            color: POSColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _buildLegenda(),
                ],
              ),
            ],
            const SizedBox(height: 32),

            // Main Content: Resource Grid
            Expanded(
              child: Obx(() {
                return GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: ResponsiveHelper.getGridColumns(context, mobile: 2, tablet: 4, desktop: 6),
                    mainAxisSpacing: isMobile ? 12 : 20,
                    crossAxisSpacing: isMobile ? 12 : 20,
                  ),
                  itemCount: controller.resources.length,
                  itemBuilder: (context, index) {
                    final resource = controller.resources[index];
                    return _buildResourceItem(resource);
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegenda({bool isMobile = false}) {
    if (isMobile) {
      return Wrap(
        spacing: 12,
        runSpacing: 8,
        children: [
          _buildLegendaItem('Tersedia', ResourceStatus.available.color),
          _buildLegendaItem('Terpakai', ResourceStatus.occupied.color),
          _buildLegendaItem('Dipesan', ResourceStatus.reserved.color),
          _buildLegendaItem('Maint.', ResourceStatus.maintenance.color),
        ],
      );
    }
    return Row(
      children: [
        _buildLegendaItem('Tersedia', ResourceStatus.available.color),
        const SizedBox(width: 16),
        _buildLegendaItem('Terpakai', ResourceStatus.occupied.color),
        const SizedBox(width: 16),
        _buildLegendaItem('Dipesan', ResourceStatus.reserved.color),
        const SizedBox(width: 16),
        _buildLegendaItem('Maint.', ResourceStatus.maintenance.color),
      ],
    );
  }

  Widget _buildLegendaItem(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: POSColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildResourceItem(ResourceModel resource) {
    bool isSelected = controller.selectedResource.value?.id == resource.id;

    return PressableScale(
      onTap: () {
        controller.selectedResource.value = resource;
        _showStatusPicker(resource);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: resource.status.color.withValues(
              alpha: isSelected ? 1.0 : 0.3,
            ),
            width: isSelected ? 3 : 2,
          ),
          boxShadow: isSelected ? POSColors.softShadow : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(resource.status.icon, color: resource.status.color, size: 32),
            const SizedBox(height: 12),
            Text(
              resource.name,
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 16,
                color: POSColors.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${resource.capacity} PAX',
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: POSColors.textSubtle,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showStatusPicker(ResourceModel resource) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(32),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Update Status ${resource.name}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: ResourceStatus.values.map((status) {
                return _buildStatusOption(resource, status);
              }).toList(),
            ),
            const SizedBox(height: 32),
            if (resource.status == ResourceStatus.occupied)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    controller.releaseResource(resource);
                    Get.back();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Selesaikan & Kosongkan',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusOption(ResourceModel resource, ResourceStatus status) {
    bool isCurrent = resource.status == status;

    return PressableScale(
      onTap: () {
        controller.updateResourceStatus(resource, status);
        Get.back();
      },
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isCurrent
                  ? status.color
                  : status.color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              status.icon,
              color: isCurrent ? Colors.white : status.color,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            status.displayName,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
              color: isCurrent ? status.color : POSColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
