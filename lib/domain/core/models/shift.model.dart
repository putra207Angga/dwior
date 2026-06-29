import 'package:hive/hive.dart';

part 'shift.model.g.dart';

@HiveType(typeId: 17)
class Shift extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String employeeId;

  @HiveField(2)
  String employeeName;

  @HiveField(3)
  DateTime startTime;

  @HiveField(4)
  DateTime? endTime;

  @HiveField(5)
  ShiftType type;

  @HiveField(6)
  double? breakDuration; // in minutes

  @HiveField(7)
  String? notes;

  Shift({
    required this.id,
    required this.employeeId,
    required this.employeeName,
    required this.startTime,
    this.endTime,
    required this.type,
    this.breakDuration,
    this.notes,
  });

  double get hoursWorked {
    if (endTime == null) return 0;
    final duration = endTime!.difference(startTime).inMinutes;
    final breakMinutes = breakDuration ?? 0;
    return (duration - breakMinutes) / 60;
  }

  bool get isOvertime {
    return hoursWorked > 8;
  }

  double get overtimeHours {
    return hoursWorked > 8 ? hoursWorked - 8 : 0;
  }

  bool get isActive {
    return endTime == null;
  }
}

@HiveType(typeId: 18)
enum ShiftType {
  @HiveField(0)
  morning,

  @HiveField(1)
  afternoon,

  @HiveField(2)
  night,

  @HiveField(3)
  fullDay,
}

extension ShiftTypeExtension on ShiftType {
  String get displayName {
    switch (this) {
      case ShiftType.morning:
        return 'Pagi';
      case ShiftType.afternoon:
        return 'Siang';
      case ShiftType.night:
        return 'Malam';
      case ShiftType.fullDay:
        return 'Full Day';
    }
  }

  String get timeRange {
    switch (this) {
      case ShiftType.morning:
        return '06:00 - 14:00';
      case ShiftType.afternoon:
        return '14:00 - 22:00';
      case ShiftType.night:
        return '22:00 - 06:00';
      case ShiftType.fullDay:
        return '08:00 - 17:00';
    }
  }
}

@HiveType(typeId: 19)
class Attendance extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String employeeId;

  @HiveField(2)
  String employeeName;

  @HiveField(3)
  DateTime date;

  @HiveField(4)
  DateTime? clockIn;

  @HiveField(5)
  DateTime? clockOut;

  @HiveField(6)
  AttendanceStatus status;

  @HiveField(7)
  String? notes;

  @HiveField(8)
  String? shiftId;

  Attendance({
    required this.id,
    required this.employeeId,
    required this.employeeName,
    required this.date,
    this.clockIn,
    this.clockOut,
    this.status = AttendanceStatus.absent,
    this.notes,
    this.shiftId,
  });

  bool get isLate {
    if (clockIn == null) return false;
    // Assuming shift starts at 08:00
    final expectedStart = DateTime(date.year, date.month, date.day, 8, 0);
    return clockIn!.isAfter(expectedStart.add(const Duration(minutes: 15)));
  }

  Duration? get workedDuration {
    if (clockIn == null || clockOut == null) return null;
    return clockOut!.difference(clockIn!);
  }
}

@HiveType(typeId: 20)
enum AttendanceStatus {
  @HiveField(0)
  present,

  @HiveField(1)
  absent,

  @HiveField(2)
  late,

  @HiveField(3)
  sick,

  @HiveField(4)
  leave,

  @HiveField(5)
  holiday,
}

extension AttendanceStatusExtension on AttendanceStatus {
  String get displayName {
    switch (this) {
      case AttendanceStatus.present:
        return 'Hadir';
      case AttendanceStatus.absent:
        return 'Tidak Hadir';
      case AttendanceStatus.late:
        return 'Terlambat';
      case AttendanceStatus.sick:
        return 'Sakit';
      case AttendanceStatus.leave:
        return 'Cuti';
      case AttendanceStatus.holiday:
        return 'Libur';
    }
  }
}
