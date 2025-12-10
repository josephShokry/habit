// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_entry_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TaskEntryAdapter extends TypeAdapter<TaskEntry> {
  @override
  final int typeId = 1;

  @override
  TaskEntry read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TaskEntry(
      fields[0] as Task,
    )..isCompleted = fields[1] as bool;
  }

  @override
  void write(BinaryWriter writer, TaskEntry obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.task)
      ..writeByte(1)
      ..write(obj.isCompleted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TaskEntryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
