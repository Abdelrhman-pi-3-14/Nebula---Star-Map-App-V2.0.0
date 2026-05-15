// data/local/mappers/constellation_cache.g.dart
// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../cache/constellation_cache.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ConstellationModelCacheAdapter
    extends TypeAdapter<ConstellationModelCache> {
  @override
  final int typeId = 0;

  @override
  ConstellationModelCache read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ConstellationModelCache(
      season: fields[0] as String,
      iauCode: fields[1] as String,
      latinName: fields[2] as String,
      frenchName: fields[3] as String,
      englishName: fields[4] as String,
      areaDegrees: fields[5] as double,
      declination: fields[6] as String,
      rightAscension: fields[7] as String,
      principalStar: fields[8] as String,
      areaCelestialSphere: fields[9] as String,
      zoneCelestialEquator: fields[10] as String,
      zoneEcliptic: fields[11] as String,
      zoneMilkyWay: fields[12] as String?,
      quadrant: fields[13] as String,
      nameOrigin: fields[14] as String,
      imageUrl: fields[15] as String,
    );
  }

  @override
  void write(BinaryWriter writer, ConstellationModelCache obj) {
    writer
      ..writeByte(16)
      ..writeByte(0)
      ..write(obj.season)
      ..writeByte(1)
      ..write(obj.iauCode)
      ..writeByte(2)
      ..write(obj.latinName)
      ..writeByte(3)
      ..write(obj.frenchName)
      ..writeByte(4)
      ..write(obj.englishName)
      ..writeByte(5)
      ..write(obj.areaDegrees)
      ..writeByte(6)
      ..write(obj.declination)
      ..writeByte(7)
      ..write(obj.rightAscension)
      ..writeByte(8)
      ..write(obj.principalStar)
      ..writeByte(9)
      ..write(obj.areaCelestialSphere)
      ..writeByte(10)
      ..write(obj.zoneCelestialEquator)
      ..writeByte(11)
      ..write(obj.zoneEcliptic)
      ..writeByte(12)
      ..write(obj.zoneMilkyWay)
      ..writeByte(13)
      ..write(obj.quadrant)
      ..writeByte(14)
      ..write(obj.nameOrigin)
      ..writeByte(15)
      ..write(obj.imageUrl);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ConstellationModelCacheAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
