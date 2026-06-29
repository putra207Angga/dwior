import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:dwior/domain/core/models/main.models.dart';

class FloorPlanController extends GetxController {
  final resources = <ResourceModel>[].obs;
  final selectedResource = Rxn<ResourceModel>();
  final isEditMode = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadFloorPlan();
  }

  void _loadFloorPlan() {
    // Mock data - in production, load from Hive
    resources.value = [
      ResourceModel(
        id: '1',
        name: 'Unit 01',
        capacity: 4,
        status: ResourceStatus.available,
        positionX: 100,
        positionY: 100,
      ),
      ResourceModel(
        id: '2',
        name: 'Unit 02',
        capacity: 2,
        status: ResourceStatus.occupied,
        positionX: 300,
        positionY: 100,
      ),
      ResourceModel(
        id: '3',
        name: 'Unit 03',
        capacity: 6,
        status: ResourceStatus.reserved,
        positionX: 500,
        positionY: 100,
      ),
    ];
  }

  void toggleEditMode() {
    isEditMode.value = !isEditMode.value;
    if (!isEditMode.value) {
      selectedResource.value = null;
    }
    HapticFeedback.mediumImpact();
  }

  void selectResource(ResourceModel resource) {
    if (isEditMode.value) {
      selectedResource.value = resource;
      HapticFeedback.lightImpact();
    }
  }

  void updateResourcePosition(ResourceModel resource, double dx, double dy) {
    final index = resources.indexWhere((t) => t.id == resource.id);
    if (index != -1) {
      resources[index] = resource.copyWith(
        positionX: resource.positionX + dx,
        positionY: resource.positionY + dy,
      );
      resources.refresh();
    }
  }

  void addResource() {
    final newResource = ResourceModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: 'Unit ${(resources.length + 1).toString().padLeft(2, '0')}',
      capacity: 4,
      status: ResourceStatus.available,
      positionX: 200,
      positionY: 200,
    );
    resources.add(newResource);
    selectedResource.value = newResource;
    HapticFeedback.mediumImpact();
  }

  void deleteResource(ResourceModel resource) {
    resources.removeWhere((t) => t.id == resource.id);
    if (selectedResource.value?.id == resource.id) {
      selectedResource.value = null;
    }
    HapticFeedback.heavyImpact();
  }

  void updateResourceCapacity(ResourceModel resource, int capacity) {
    final index = resources.indexWhere((t) => t.id == resource.id);
    if (index != -1) {
      resources[index] = resource.copyWith(capacity: capacity);
      resources.refresh();
    }
  }

  void saveFloorPlan() {
    // In production, save to Hive
    HapticFeedback.heavyImpact();
    Get.snackbar(
      'Berhasil!',
      'Layout aset berhasil disimpan',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }
}
