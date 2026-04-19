// data/remote/solar_system/solar_system_model.dart
import 'package:nebula/data/remote/solar_system/around_planet.dart';
import 'package:nebula/data/remote/solar_system/mass_model.dart';
import 'package:nebula/data/remote/solar_system/moon_model.dart';
import 'package:nebula/data/remote/solar_system/value_model.dart';

class SolarSystemModel {
  final String? id;
  final String? name;
  final String? englishName;
  final bool? isPlanet;

  final List<Moon>? moons;

  final int? semimajorAxis;
  final int? perihelion;
  final int? aphelion;

  final double? eccentricity;
  final double? inclination;

  final Mass? mass;
  final Volume? vol;

  final double? density;
  final double? gravity;
  final double? escape;

  final int? meanRadius;
  final int? equaRadius;
  final int? polarRadius;

  final double? flattening;
  final String? dimension;

  final double? sideralOrbit;
  final double? sideralRotation;

  final AroundPlanet? aroundPlanet;

  final String? discoveredBy;
  final String? discoveryDate;
  final String? alternativeName;

  final double? axialTilt;
  final int? avgTemp;

  final double? mainAnomaly;
  final double? argPeriapsis;
  final double? longAscNode;

  final String? bodyType;

  SolarSystemModel({
    this.id,
    this.name,
    this.englishName,
    this.isPlanet,
    this.moons,
    this.semimajorAxis,
    this.perihelion,
    this.aphelion,
    this.eccentricity,
    this.inclination,
    this.mass,
    this.vol,
    this.density,
    this.gravity,
    this.escape,
    this.meanRadius,
    this.equaRadius,
    this.polarRadius,
    this.flattening,
    this.dimension,
    this.sideralOrbit,
    this.sideralRotation,
    this.aroundPlanet,
    this.discoveredBy,
    this.discoveryDate,
    this.alternativeName,
    this.axialTilt,
    this.avgTemp,
    this.mainAnomaly,
    this.argPeriapsis,
    this.longAscNode,
    this.bodyType,
  });

  factory SolarSystemModel.fromJson(Map<String, dynamic> json) {
    return SolarSystemModel(
      id: json['id'],
      name: json['name'],
      englishName: json['englishName'],
      isPlanet: json['isPlanet'],

      moons: (json['moons'] as List?)
          ?.map((e) => Moon.fromJson(e))
          .toList(),

      semimajorAxis: json['semimajorAxis'],
      perihelion: json['perihelion'],
      aphelion: json['aphelion'],

      eccentricity: (json['eccentricity'] as num?)?.toDouble(),
      inclination: (json['inclination'] as num?)?.toDouble(),

      mass: json['mass'] != null ? Mass.fromJson(json['mass']) : null,
      vol: json['vol'] != null ? Volume.fromJson(json['vol']) : null,

      density: (json['density'] as num?)?.toDouble(),
      gravity: (json['gravity'] as num?)?.toDouble(),
      escape: (json['escape'] as num?)?.toDouble(),

      meanRadius: json['meanRadius'],
      equaRadius: json['equaRadius'],
      polarRadius: json['polarRadius'],

      flattening: (json['flattening'] as num?)?.toDouble(),
      dimension: json['dimension'],

      sideralOrbit: (json['sideralOrbit'] as num?)?.toDouble(),
      sideralRotation: (json['sideralRotation'] as num?)?.toDouble(),

      aroundPlanet: json['aroundPlanet'] != null
          ? AroundPlanet.fromJson(json['aroundPlanet'])
          : null,

      discoveredBy: json['discoveredBy'],
      discoveryDate: json['discoveryDate'],
      alternativeName: json['alternativeName'],

      axialTilt: (json['axialTilt'] as num?)?.toDouble(),
      avgTemp: json['avgTemp'],

      mainAnomaly: (json['mainAnomaly'] as num?)?.toDouble(),
      argPeriapsis: (json['argPeriapsis'] as num?)?.toDouble(),
      longAscNode: (json['longAscNode'] as num?)?.toDouble(),

      bodyType: json['bodyType'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'englishName': englishName,
        'isPlanet': isPlanet,
        'moons': moons?.map((e) => e.toJson()).toList(),
        'semimajorAxis': semimajorAxis,
        'perihelion': perihelion,
        'aphelion': aphelion,
        'eccentricity': eccentricity,
        'inclination': inclination,
        'mass': mass?.toJson(),
        'vol': vol?.toJson(),
        'density': density,
        'gravity': gravity,
        'escape': escape,
        'meanRadius': meanRadius,
        'equaRadius': equaRadius,
        'polarRadius': polarRadius,
        'flattening': flattening,
        'dimension': dimension,
        'sideralOrbit': sideralOrbit,
        'sideralRotation': sideralRotation,
        'aroundPlanet': aroundPlanet?.toJson(),
        'discoveredBy': discoveredBy,
        'discoveryDate': discoveryDate,
        'alternativeName': alternativeName,
        'axialTilt': axialTilt,
        'avgTemp': avgTemp,
        'mainAnomaly': mainAnomaly,
        'argPeriapsis': argPeriapsis,
        'longAscNode': longAscNode,
        'bodyType': bodyType,
      };
}