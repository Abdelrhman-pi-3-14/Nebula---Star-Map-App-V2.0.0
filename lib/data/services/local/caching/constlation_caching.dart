// data/services/local/caching/constlation_caching.dart
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:nebula/data/local/cache/constellation_cache.dart';
import 'package:nebula/data/remote/constaltions_model.dart';
import 'package:nebula/data/remote/image_model.dart';

class ConstellationCaching {
  final Box _constellationBox;

  ConstellationCaching(this._constellationBox);

  bool isReady() => _constellationBox.isOpen;

  bool hasCache() => _constellationBox.isNotEmpty;

  Future<void> cacheConstellations(
    List<ConstellationModel> constellations,
  ) async {
    try {
      if (!isReady()) {
        debugPrint('Hive box is not open');
        return;
      }

      final cacheModels = constellations
          .map(
            (model) => ConstellationModelCache(
              season: model.season,
              iauCode: model.iauCode,
              latinName: model.latinName,
              frenchName: model.frenchName,
              englishName: model.englishName,
              areaDegrees: model.areaDegrees,
              declination: model.declination,
              rightAscension: model.rightAscension,
              principalStar: model.principalStar,
              areaCelestialSphere: model.areaCelestialSphere,
              zoneCelestialEquator: model.zoneCelestialEquator,
              zoneEcliptic: model.zoneEcliptic,
              zoneMilkyWay: model.zoneMilkyWay,
              quadrant: model.quadrant,
              nameOrigin: model.nameOrigin,
              imageUrl: model.image.url,
            ),
          )
          .toList();

      await _constellationBox.put('cache', cacheModels);
    } catch (e) {
      debugPrint('Error caching constellations: $e');
    }
  }

  Future<List<ConstellationModel>> getCachedConstellations() async {
    try {
      if (!isReady()) {
        debugPrint('Hive box is not open');
        return [];
      }

      if (!hasCache()) {
        debugPrint('No cached constellations found');
        return [];
      }

      final List cached =
          _constellationBox.get('cache', defaultValue: []) ?? [];

      return cached.map((model) {
        final m = model as ConstellationModelCache;

        return ConstellationModel(
          season: m.season,
          iauCode: m.iauCode,
          latinName: m.latinName,
          frenchName: m.frenchName,
          englishName: m.englishName,
          areaDegrees: m.areaDegrees,
          declination: m.declination,
          rightAscension: m.rightAscension,
          principalStar: m.principalStar,
          areaCelestialSphere: m.areaCelestialSphere,
          zoneCelestialEquator: m.zoneCelestialEquator,
          zoneEcliptic: m.zoneEcliptic,
          zoneMilkyWay: m.zoneMilkyWay,
          quadrant: m.quadrant,
          nameOrigin: m.nameOrigin,
          image: ImageModel.fromJson({'url': m.imageUrl}),
        );
      }).toList();
    } catch (e) {
      debugPrint('Error retrieving cached constellations: $e');
      return [];
    }
  }
}