// data/local/cache/constellation_cache.dart
import 'package:hive/hive.dart';

part '../mappers/constellation_cache.g.dart';

@HiveType(typeId: 0)
class ConstellationModelCache extends HiveObject {
  @HiveField(0)
  final String season;

  @HiveField(1)
  final String iauCode;

  @HiveField(2)
  final String latinName;

  @HiveField(3)
  final String frenchName;

  @HiveField(4)
  final String englishName;

  @HiveField(5)
  final double areaDegrees;

  @HiveField(6)
  final String declination;

  @HiveField(7)
  final String rightAscension;

  @HiveField(8)
  final String principalStar;

  @HiveField(9)
  final String areaCelestialSphere;

  @HiveField(10)
  final String zoneCelestialEquator;

  @HiveField(11)
  final String zoneEcliptic;

  @HiveField(12)
  final String? zoneMilkyWay;

  @HiveField(13)
  final String quadrant;

  @HiveField(14)
  final String nameOrigin;

  @HiveField(15)
  final String imageUrl;

  ConstellationModelCache({
    required this.season,
    required this.iauCode,
    required this.latinName,
    required this.frenchName,
    required this.englishName,
    required this.areaDegrees,
    required this.declination,
    required this.rightAscension,
    required this.principalStar,
    required this.areaCelestialSphere,
    required this.zoneCelestialEquator,
    required this.zoneEcliptic,
    this.zoneMilkyWay,
    required this.quadrant,
    required this.nameOrigin,
    required this.imageUrl,
  });

  static double _toDouble(dynamic value) {
    if (value == null) return 0;
    if (value is num) return value.toDouble();
    if (value is String) {
      return double.tryParse(value.replaceAll(',', '.')) ?? 0;
    }
    return 0;
  }

  static String _toString(dynamic value) {
    return value?.toString() ?? '';
  }

  factory ConstellationModelCache.fromJson(Map<String, dynamic> json) {
    return ConstellationModelCache(
      season: _toString(json['season_saison']),
      iauCode: _toString(json['iau_code']),
      latinName: _toString(json['latin_name_nom_latin']),
      frenchName: _toString(json['french_name_nom_francais']),
      englishName: _toString(json['english_name_nom_en_anglais']),
      areaDegrees: _toDouble(json['constellation_area_in_degrees_etendue_de_la_constellation_en_degres_2']),
      declination: _toString(json['dec_declinaison']),
      rightAscension: _toString(json['test']),
      principalStar: _toString(json['principal_star_etoile_principale']),
      areaCelestialSphere: _toString(json['constellation_area_in_of_the_celestial_sphere_etendue_de_la_constellation_en_de_la_sphere_celeste']),
      zoneCelestialEquator: _toString(json['constellation_zone_celestial_equator_zone_de_la_constellation_equateur_celeste']),
      zoneEcliptic: _toString(json['constellation_zone_ecliptic_zone_de_la_constellation_ecliptique']),
      zoneMilkyWay: json['constellation_zone_milky_way_zone_de_la_constellation_voie_lactee']?.toString(),
      quadrant: _toString(json['quad_repere_de_l_hemisphere_et_du_quadrant']),
      nameOrigin: _toString(json['name_origin_origine_de_l_apellation']),
      imageUrl: _toString(json['image']?['url']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'season_saison': season,
      'iau_code': iauCode,
      'latin_name_nom_latin': latinName,
      'french_name_nom_francais': frenchName,
      'english_name_nom_en_anglais': englishName,
      'constellation_area_in_degrees_etendue_de_la_constellation_en_degres_2': areaDegrees,
      'dec_declinaison': declination,
      'test': rightAscension,
      'principal_star_etoile_principale': principalStar,
      'constellation_area_in_of_the_celestial_sphere_etendue_de_la_constellation_en_de_la_sphere_celeste': areaCelestialSphere,
      'constellation_zone_celestial_equator_zone_de_la_constellation_equateur_celeste': zoneCelestialEquator,
      'constellation_zone_ecliptic_zone_de_la_constellation_ecliptique': zoneEcliptic,
      'constellation_zone_milky_way_zone_de_la_constellation_voie_lactee': zoneMilkyWay,
      'quad_repere_de_l_hemisphere_et_du_quadrant': quadrant,
      'name_origin_origine_de_l_apellation': nameOrigin,
      'image': imageUrl,
    };
  }
}