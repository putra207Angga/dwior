import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'table.model.g.dart';

@HiveType(typeId: 7)
class ResourceModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String name; // Renamed from number

  @HiveField(2)
  int capacity;

  @HiveField(3)
  ResourceStatus status;

  @HiveField(4)
  String? currentOrderId;

  @HiveField(5)
  double positionX;

  @HiveField(6)
  double positionY;

  @HiveField(7)
  String? category; // Renamed from floorPlanId

  @HiveField(8)
  DateTime? occupiedSince;

  @HiveField(9)
  String type; // Added type (Table, Room, Vehicle, etc.)

  ResourceModel({
    required this.id,
    required this.name,
    required this.capacity,
    this.status = ResourceStatus.available,
    this.currentOrderId,
    this.positionX = 0,
    this.positionY = 0,
    this.category,
    this.occupiedSince,
    this.type = "Unit",
  });

  ResourceModel copyWith({
    String? name,
    int? capacity,
    ResourceStatus? status,
    String? currentOrderId,
    double? positionX,
    double? positionY,
    String? category,
    DateTime? occupiedSince,
    String? type,
  }) {
    return ResourceModel(
      id: id,
      name: name ?? this.name,
      capacity: capacity ?? this.capacity,
      status: status ?? this.status,
      currentOrderId: currentOrderId ?? this.currentOrderId,
      positionX: positionX ?? this.positionX,
      positionY: positionY ?? this.positionY,
      category: category ?? this.category,
      occupiedSince: occupiedSince ?? this.occupiedSince,
      type: type ?? this.type,
    );
  }

  void occupy(String orderId) {
    status = ResourceStatus.occupied;
    currentOrderId = orderId;
    occupiedSince = DateTime.now();
  }

  void release() {
    status = ResourceStatus.available;
    currentOrderId = null;
    occupiedSince = null;
  }

  Duration? get occupiedDuration {
    if (occupiedSince == null) return null;
    return DateTime.now().difference(occupiedSince!);
  }
}

@HiveType(typeId: 8)
enum ResourceStatus {
  @HiveField(0)
  available,

  @HiveField(1)
  occupied,

  @HiveField(2)
  reserved,

  @HiveField(3)
  maintenance, // Renamed from cleaning
}

extension ResourceStatusExtension on ResourceStatus {
  String get displayName {
    switch (this) {
      case ResourceStatus.available:
        return 'Tersedia';
      case ResourceStatus.occupied:
        return 'Terpakai'; // Generic
      case ResourceStatus.reserved:
        return 'Dipesan';
      case ResourceStatus.maintenance:
        return 'Perawatan'; // Generic
    }
  }

  Color get color {
    switch (this) {
      case ResourceStatus.available:
        return const Color(0xFF4CAF50);
      case ResourceStatus.occupied:
        return const Color(0xFFF44336);
      case ResourceStatus.reserved:
        return const Color(0xFFFF9800);
      case ResourceStatus.maintenance:
        return const Color(0xFF9E9E9E);
    }
  }

  IconData get icon {
    switch (this) {
      case ResourceStatus.available:
        return Icons.check_circle_rounded;
      case ResourceStatus.occupied:
        return Icons.event_available_rounded;
      case ResourceStatus.reserved:
        return Icons.event_note_rounded;
      case ResourceStatus.maintenance:
        return Icons.build_rounded;
    }
  }
}
