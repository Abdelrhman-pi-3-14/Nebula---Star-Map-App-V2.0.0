// data/local/mappers/image_cache.g.dart
// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../cache/image_cache.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ImageModelCacheAdapter extends TypeAdapter<ImageModelCache> {
  @override
  final int typeId = 1;

  @override
  ImageModelCache read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ImageModelCache(
      thumbnail: fields[0] as bool,
      filename: fields[1] as String,
      format: fields[2] as String,
      width: fields[3] as int,
      mimetype: fields[4] as String,
      etag: fields[5] as String,
      id: fields[6] as String,
      lastSynchronized: fields[7] as String,
      colorSummary: (fields[8] as List).cast<String>(),
      height: fields[9] as int,
      url: fields[10] as String,
    );
  }

  @override
  void write(BinaryWriter writer, ImageModelCache obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.thumbnail)
      ..writeByte(1)
      ..write(obj.filename)
      ..writeByte(2)
      ..write(obj.format)
      ..writeByte(3)
      ..write(obj.width)
      ..writeByte(4)
      ..write(obj.mimetype)
      ..writeByte(5)
      ..write(obj.etag)
      ..writeByte(6)
      ..write(obj.id)
      ..writeByte(7)
      ..write(obj.lastSynchronized)
      ..writeByte(8)
      ..write(obj.colorSummary)
      ..writeByte(9)
      ..write(obj.height)
      ..writeByte(10)
      ..write(obj.url);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImageModelCacheAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
