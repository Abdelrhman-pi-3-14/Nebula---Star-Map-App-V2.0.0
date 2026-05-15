// data/remote/constaltions_model.dart
import 'package:nebula/data/remote/image_model.dart';

class ConstellationModel {
  final String season;
  final String iauCode;
  final String latinName;
  final String frenchName;
  final String englishName;
  final double areaDegrees;
  final String declination;
  final String rightAscension;
  final String principalStar;
  final String areaCelestialSphere;
  final String zoneCelestialEquator;
  final String zoneEcliptic;
  final String? zoneMilkyWay;
  final String quadrant;
  final String nameOrigin;
  final ImageModel image;

  ConstellationModel({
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
    required this.image,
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

  factory ConstellationModel.fromJson(Map<String, dynamic> json) {
    return ConstellationModel(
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
      image: ImageModel.fromJson(json['image'] ?? {}),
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
      'image': image.toJson(),
    };
  }
}