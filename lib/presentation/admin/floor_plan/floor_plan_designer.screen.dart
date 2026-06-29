import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/presentation/admin/floor_plan/controllers/floor_plan.controller.dart';
import 'package:dwior/infrastructure/theme/widgets/pressable_scale.dart';

class FloorPlanDesignerScreen extends GetView<FloorPlanController> {
  const FloorPlanDesignerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: POSColors.background,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: Row(
              children: [
                Expanded(child: _buildCanvas()),
                _buildSidebar(),
              ],
            ),
          ),
        ],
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
            child: const Icon(
              Icons.grid_view_rounded,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Aset & Unit Designer',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: POSColors.textPrimary,
                  ),
                ),
                Text(
                  'Atur tata letak meja, ruangan, atau unit operasional',
                  style: TextStyle(
                    fontSize: 14,
                    color: POSColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Obx(
            () => PressableScale(
              onTap: controller.toggleEditMode,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: controller.isEditMode.value
                      ? POSColors.primary
                      : POSColors.background,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: POSColors.primary, width: 2),
                ),
                child: Row(
                  children: [
                    Icon(
                      controller.isEditMode.value ? Icons.check : Icons.edit,
                      color: controller.isEditMode.value
                          ? Colors.white
                          : POSColors.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      controller.isEditMode.value
                          ? 'Selesai Edit'
                          : 'Edit Mode',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: controller.isEditMode.value
                            ? Colors.white
                            : POSColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          PressableScale(
            onTap: controller.saveFloorPlan,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                gradient: POSColors.primaryGradient,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.save, color: Colors.white, size: 20),
                  SizedBox(width: 8),
                  Text(
                    'Simpan Layout',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCanvas() {
    return Container(
      margin: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: POSColors.softShadow,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            // Grid background
            CustomPaint(painter: GridPainter(), size: Size.infinite),
            // Resources
            Obx(
              () => Stack(
                children: controller.resources
                    .map((resource) => _buildDraggableResource(resource))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDraggableResource(ResourceModel resource) {
    return Positioned(
      left: resource.positionX,
      top: resource.positionY,
      child: Obx(() {
        final isSelected = controller.selectedResource.value?.id == resource.id;
        final isEditMode = controller.isEditMode.value;

        return GestureDetector(
          onTap: () => controller.selectResource(resource),
          onPanUpdate: isEditMode
              ? (details) {
                  controller.updateResourcePosition(
                    resource,
                    details.delta.dx,
                    details.delta.dy,
                  );
                }
              : null,
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: resource.status.color.withValues(alpha: 0.2),
              border: Border.all(
                color: isSelected ? POSColors.primary : resource.status.color,
                width: isSelected ? 3 : 2,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: isSelected ? POSColors.softShadow : [],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  resource.status.icon,
                  color: resource.status.color,
                  size: 32,
                ),
                const SizedBox(height: 8),
                Text(
                  resource.name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: resource.status.color,
                  ),
                ),
                Text(
                  '${resource.capacity} PAX',
                  style: const TextStyle(
                    fontSize: 12,
                    color: POSColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildSidebar() {
    return Container(
      width: 300,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: POSColors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Alat Bantu',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: POSColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 16),
                PressableScale(
                  onTap: controller.addResource,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: POSColors.primaryGradient,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_box_rounded, color: Colors.white),
                        SizedBox(width: 8),
                        Text(
                          'Tambah Unit',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(),
          Obx(() {
            final selectedResource = controller.selectedResource.value;
            if (selectedResource == null) {
              return const Expanded(
                child: Center(
                  child: Text(
                    'Pilih unit untuk edit',
                    style: TextStyle(color: POSColors.textSecondary),
                  ),
                ),
              );
            }

            return Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Edit Unit',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: POSColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildInfoRow('Nama', selectedResource.name),
                    const SizedBox(height: 12),
                    _buildInfoRow(
                      'Status',
                      selectedResource.status.displayName,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Kapasitas',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: POSColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            if (selectedResource.capacity > 1) {
                              controller.updateResourceCapacity(
                                selectedResource,
                                selectedResource.capacity - 1,
                              );
                            }
                          },
                          icon: const Icon(Icons.remove_circle_outline),
                          color: POSColors.primary,
                        ),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: POSColors.background,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '${selectedResource.capacity} PAX',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: POSColors.textPrimary,
                              ),
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            controller.updateResourceCapacity(
                              selectedResource,
                              selectedResource.capacity + 1,
                            );
                          },
                          icon: const Icon(Icons.add_circle_outline),
                          color: POSColors.primary,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    PressableScale(
                      onTap: () => controller.deleteResource(selectedResource),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: POSColors.error,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.delete_forever_rounded,
                              color: Colors.white,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Hapus Unit',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 14, color: POSColors.textSecondary),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: POSColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = POSColors.border.withValues(alpha: 0.3)
      ..strokeWidth = 1;

    const gridSize = 50.0;

    // Vertical lines
    for (double x = 0; x < size.width; x += gridSize) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    // Horizontal lines
    for (double y = 0; y < size.height; y += gridSize) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
