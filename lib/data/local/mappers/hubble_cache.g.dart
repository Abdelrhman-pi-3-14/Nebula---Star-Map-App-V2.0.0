// data/local/mappers/hubble_cache.g.dart
// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../cache/hubble_cache.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HubblePhotoCacheAdapter extends TypeAdapter<HubblePhotoCacheModel> {
  @override
  final int typeId = 2;

  @override
  HubblePhotoCacheModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HubblePhotoCacheModel(
      photoId: fields[0] as int,
      title: fields[1] as String,
      description: fields[2] as String,
      image: fields[3] as ImageModel,
      dateTaken: fields[4] as String,
      height: fields[5] as int,
      width: fields[6] as int,
      license: fields[7] as String,
      albumId: fields[8] as int,
      albumName: fields[9] as String,
      pageUrl: fields[10] as String,
      tags: fields[11] as String,
    );
  }

  @override
  void write(BinaryWriter writer, HubblePhotoCacheModel obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.photoId)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.image)
      ..writeByte(4)
      ..write(obj.dateTaken)
      ..writeByte(5)
      ..write(obj.height)
      ..writeByte(6)
      ..write(obj.width)
      ..writeByte(7)
      ..write(obj.license)
      ..writeByte(8)
      ..write(obj.albumId)
      ..writeByte(9)
      ..write(obj.albumName)
      ..writeByte(10)
      ..write(obj.pageUrl)
      ..writeByte(11)
      ..write(obj.tags);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HubblePhotoCacheAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
