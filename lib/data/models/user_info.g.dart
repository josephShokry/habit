// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_info.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserInfoAdapter extends TypeAdapter<UserInfo> {
  @override
  final int typeId = 1;

  @override
  UserInfo read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserInfo(
      xp: fields[0] as int,
      level: fields[1] as int,
      lastUserLoginDate: fields[3] as DateTime?,
      maxHp: fields[5] == null ? 100 : fields[5] as int,
    )
      .._hp = fields[2] as int?
      .._coins = fields[4] as int?;
  }

  @override
  void write(BinaryWriter writer, UserInfo obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.xp)
      ..writeByte(1)
      ..write(obj.level)
      ..writeByte(2)
      ..write(obj._hp)
      ..writeByte(3)
      ..write(obj.lastUserLoginDate)
      ..writeByte(4)
      ..write(obj._coins)
      ..writeByte(5)
      ..write(obj.maxHp);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserInfoAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
