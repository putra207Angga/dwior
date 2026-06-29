// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee.model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class EmployeeAdapter extends TypeAdapter<Employee> {
  @override
  final int typeId = 28;

  @override
  Employee read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Employee(
      id: fields[0] as String,
      name: fields[1] as String,
      email: fields[2] as String,
      phone: fields[3] as String,
      role: fields[4] as EmployeeRole,
      branchId: fields[5] as String?,
      branchName: fields[6] as String?,
      pin: fields[7] as String,
      password: fields[8] as String?,
      isActive: fields[9] as bool,
      joinDate: fields[10] as DateTime?,
      photoUrl: fields[11] as String?,
      salary: fields[12] as double?,
      address: fields[13] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Employee obj) {
    writer
      ..writeByte(14)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.email)
      ..writeByte(3)
      ..write(obj.phone)
      ..writeByte(4)
      ..write(obj.role)
      ..writeByte(5)
      ..write(obj.branchId)
      ..writeByte(6)
      ..write(obj.branchName)
      ..writeByte(7)
      ..write(obj.pin)
      ..writeByte(8)
      ..write(obj.password)
      ..writeByte(9)
      ..write(obj.isActive)
      ..writeByte(10)
      ..write(obj.joinDate)
      ..writeByte(11)
      ..write(obj.photoUrl)
      ..writeByte(12)
      ..write(obj.salary)
      ..writeByte(13)
      ..write(obj.address);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EmployeeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class EmployeeRoleAdapter extends TypeAdapter<EmployeeRole> {
  @override
  final int typeId = 27;

  @override
  EmployeeRole read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return EmployeeRole.admin;
      case 1:
        return EmployeeRole.manager;
      case 2:
        return EmployeeRole.cashier;
      case 3:
        return EmployeeRole.kitchen;
      case 4:
        return EmployeeRole.waiter;
      default:
        return EmployeeRole.admin;
    }
  }

  @override
  void write(BinaryWriter writer, EmployeeRole obj) {
    switch (obj) {
      case EmployeeRole.admin:
        writer.writeByte(0);
        break;
      case EmployeeRole.manager:
        writer.writeByte(1);
        break;
      case EmployeeRole.cashier:
        writer.writeByte(2);
        break;
      case EmployeeRole.kitchen:
        writer.writeByte(3);
        break;
      case EmployeeRole.waiter:
        writer.writeByte(4);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EmployeeRoleAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
