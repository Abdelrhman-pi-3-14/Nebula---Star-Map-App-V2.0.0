// data/repositories/star_constellations.dart
import 'package:flutter/material.dart';
import 'package:nebula/data/remote/constaltions_model.dart';
import 'package:nebula/data/services/local/caching/constlation_caching.dart';
import 'package:nebula/data/services/remote/constilation_service.dart';

class ConstellationsRepo {
  final ConstellationsService _service;
  final ConstellationCaching _cache;

  ConstellationsRepo(this._service, this._cache);

  Future<List<ConstellationModel>> getConstellations({int limit = 3}) async {
    if (!_cache.isReady()) {
      debugPrint('Hive box is not ready, attempting to fetch from API directly');
      return await _service.fetchConstellations();
    }

    if (_cache.hasCache()) {
      final cachedData = await _cache.getCachedConstellations();
      if (cachedData.isNotEmpty) {
        debugPrint('Returning data from Cache');
        return cachedData;
      }
    }

    debugPrint('No cache found, requesting from API...');
    int attempts = 0;
    while (attempts < 3) {
      try {
        final data = await _service.fetchConstellations();
        
        if (data.isNotEmpty) {
          await _cache.cacheConstellations(data);
          debugPrint('Data cached successfully');
        }
        
        return data;
      } catch (e) {
        attempts++;
        debugPrint('Attempt $attempts failed: $e');
        if (attempts >= 3) break;
        await Future.delayed(Duration(seconds: 1 << attempts));
      }
    }

    return [];
  }

  Future<bool> hasCachedConstellations() async => _cache.hasCache();
}