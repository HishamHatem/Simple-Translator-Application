// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_trans.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HiveTransAdapter extends TypeAdapter<HiveTrans> {
  @override
  final int typeId = 1;

  @override
  HiveTrans read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HiveTrans(
      originalText: fields[1] as String,
      translatedText: fields[2] as String,
      fromLang: fields[3] as String,
      toLang: fields[4] as String,
      matchesJson: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, HiveTrans obj) {
    writer
      ..writeByte(5)
      ..writeByte(1)
      ..write(obj.originalText)
      ..writeByte(2)
      ..write(obj.translatedText)
      ..writeByte(3)
      ..write(obj.fromLang)
      ..writeByte(4)
      ..write(obj.toLang)
      ..writeByte(5)
      ..write(obj.matchesJson);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HiveTransAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
