// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plugin_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PluginAdapter extends TypeAdapter<Plugin> {
  @override
  final int typeId = 1;

  @override
  Plugin read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Plugin(
      id: fields[0] as String,
      name: fields[1] as String,
      description: fields[2] as String,
      version: fields[3] as String,
      author: fields[4] as String,
      isEnabled: fields[5] as bool,
      installedAt: fields[6] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, Plugin obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.version)
      ..writeByte(4)
      ..write(obj.author)
      ..writeByte(5)
      ..write(obj.isEnabled)
      ..writeByte(6)
      ..write(obj.installedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PluginAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
