// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payroll.model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PayrollAdapter extends TypeAdapter<Payroll> {
  @override
  final int typeId = 30;

  @override
  Payroll read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Payroll(
      id: fields[0] as String,
      employeeId: fields[1] as String,
      employeeName: fields[2] as String,
      periodStart: fields[3] as DateTime,
      periodEnd: fields[4] as DateTime,
      baseSalary: fields[5] as double,
      commission: fields[6] as double,
      overtime: fields[7] as double,
      bonus: fields[8] as double,
      deductions: fields[9] as double,
      netPay: fields[10] as double,
      workDays: fields[11] as int,
      totalSales: fields[12] as double,
      status: fields[13] as PayrollStatus,
      paidDate: fields[14] as DateTime?,
      notes: fields[15] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Payroll obj) {
    writer
      ..writeByte(16)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.employeeId)
      ..writeByte(2)
      ..write(obj.employeeName)
      ..writeByte(3)
      ..write(obj.periodStart)
      ..writeByte(4)
      ..write(obj.periodEnd)
      ..writeByte(5)
      ..write(obj.baseSalary)
      ..writeByte(6)
      ..write(obj.commission)
      ..writeByte(7)
      ..write(obj.overtime)
      ..writeByte(8)
      ..write(obj.bonus)
      ..writeByte(9)
      ..write(obj.deductions)
      ..writeByte(10)
      ..write(obj.netPay)
      ..writeByte(11)
      ..write(obj.workDays)
      ..writeByte(12)
      ..write(obj.totalSales)
      ..writeByte(13)
      ..write(obj.status)
      ..writeByte(14)
      ..write(obj.paidDate)
      ..writeByte(15)
      ..write(obj.notes);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PayrollAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class PayrollStatusAdapter extends TypeAdapter<PayrollStatus> {
  @override
  final int typeId = 31;

  @override
  PayrollStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return PayrollStatus.draft;
      case 1:
        return PayrollStatus.approved;
      case 2:
        return PayrollStatus.paid;
      case 3:
        return PayrollStatus.cancelled;
      default:
        return PayrollStatus.draft;
    }
  }

  @override
  void write(BinaryWriter writer, PayrollStatus obj) {
    switch (obj) {
      case PayrollStatus.draft:
        writer.writeByte(0);
        break;
      case PayrollStatus.approved:
        writer.writeByte(1);
        break;
      case PayrollStatus.paid:
        writer.writeByte(2);
        break;
      case PayrollStatus.cancelled:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PayrollStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
