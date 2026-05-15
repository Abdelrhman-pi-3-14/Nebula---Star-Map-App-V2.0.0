// data/repositories/hubble_repo.dart
import 'package:flutter/material.dart';
import 'package:nebula/data/remote/hubble_images.dart';
import 'package:nebula/data/services/local/caching/hubble_caching.dart';
import 'package:nebula/data/services/remote/hubble_service.dart';

class HubbleRepo {
  final HubbleService _service;
  final HubbleCaching _cache;

  HubbleRepo(this._service, this._cache);

  Future<List<HubblePhotoModel>> getHubblePhotos({int limit = 3}) async {
    if (!_cache.isReady()) {
      debugPrint('Hubble Cache (Hive) is not ready. Fetching directly from API.');
      return await _service.fetchHubblePhotos();
    }

    if (_cache.hasCache()) {
      final cachedPhotos = await _cache.hubbleCachedPhotos();
      if (cachedPhotos.isNotEmpty) {
        debugPrint('Serving Hubble photos from Cache.');
        return cachedPhotos;
      }
    }

    debugPrint('Hubble cache empty. Requesting from API...');
    int attempts = 0;
    while (attempts < 3) {
      try {
        final photos = await _service.fetchHubblePhotos();
        
        if (photos.isNotEmpty) {
          await _cache.cachePhotos(photos);
          debugPrint('Hubble photos successfully cached.');
        }
        
        return photos;
      } catch (e) {
        attempts++;
        debugPrint('Hubble API Attempt $attempts failed: $e');
        if (attempts >= 3) break;
        await Future.delayed(Duration(seconds: 1 << attempts));
      }
    }

    return [];
  }

  Future<bool> hasCachedPhotos() async => _cache.hasCache();
}