// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'extracted_data_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ExtractedDataModelAdapter extends TypeAdapter<ExtractedDataModel> {
  @override
  final int typeId = 0;

  @override
  ExtractedDataModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ExtractedDataModel(
      id: fields[0] as String,
      content: fields[1] as String,
      type: fields[2] as String,
      timestamp: fields[3] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, ExtractedDataModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.content)
      ..writeByte(2)
      ..write(obj.type)
      ..writeByte(3)
      ..write(obj.timestamp);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ExtractedDataModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
