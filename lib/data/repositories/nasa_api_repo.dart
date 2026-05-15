// data/repositories/nasa_api_repo.dart
import 'package:flutter/material.dart';
import 'package:nebula/data/remote/nasa_api_model.dart';
import 'package:nebula/data/services/local/caching/nasa_caching.dart';
import 'package:nebula/data/services/remote/nasa_pic_of_day.dart';

class NasaApiRepo {
  final NasaApiCaching _apodCaching;
  final NasaPicOfDay _apodService;

  bool _isBackgroundFetchRunning = false;

  NasaApiRepo(this._apodCaching, this._apodService);

 Future<ApodModel> fetchForFirstTime({int maxRetries = 3}) async {
 
  final isCacheReady = _apodCaching.isReady();
  if (!isCacheReady) {
    throw Exception("Cache not initialised – Hive box not open");
  }

  final todayCached = await _apodCaching.getTodayApod();
  if (todayCached != null) {
    debugPrint('[APOD_CACHE] First-time fetch skipped – already cached for today');
    return todayCached;
  }

  int attempt = 0;
  while (attempt < maxRetries) {
    try {
      final fresh = await _apodService.fetchPicOfDay();
      await _apodCaching.cacheApod(fresh);
      debugPrint('[APOD_CACHE] Fetched and cached fresh APOD for ${fresh.date}');
      return fresh;
    } catch (e, stack) {
      debugPrint('[APOD_CACHE] Attempt $attempt failed: $e');
      debugPrint(stack.toString());
      attempt++;
      if (attempt >= maxRetries) {
        throw Exception("Failed to fetch first-time data after $maxRetries attempts");
      }
      await Future.delayed(Duration(seconds: 1 << attempt));
    }
  }
  throw Exception("Unreachable");
}
  Future<bool> hasCachedApod() async {
    final cached = await _apodCaching.getTodayApod();
    return cached != null;
  }

  Future<ApodModel?> getTodayApod() async {
    try {
      final cached = await _apodCaching.getTodayApod();
      final stale = await _isStale();

      if (cached != null && !stale) {
        return cached;
      }

      if (cached != null && stale) {
        _triggerBackgroundRefresh(); 
        return cached;
      }

      final fresh = await _apodService.fetchPicOfDay();
      await _apodCaching.cacheApod(fresh);
      debugPrint('[APOD_CACHE] Returning fresh APOD for ${fresh.date}');
      return fresh;
    } catch (_) {
      return await _apodCaching.getTodayApod();
    }
  }

  Future<ApodModel?> refreshApod() async {
    if (_isBackgroundFetchRunning) return null; 

    _isBackgroundFetchRunning = true;
    try {
      final fresh = await _apodService.fetchPicOfDay();
      await _apodCaching.cacheApod(fresh);
      return fresh;
    } catch (_) {
      return null;
    } finally {
      _isBackgroundFetchRunning = false;
    }
  }


  Future<bool> _isStale() async {
    final lastFetch = await _apodCaching.getLastFetchTime();
    if (lastFetch == null) return true;
    return DateTime.now().difference(lastFetch) > const Duration(hours: 12);
  }

  void _triggerBackgroundRefresh() {
    if (_isBackgroundFetchRunning) return; 

    _isBackgroundFetchRunning = true;
    _apodService.fetchPicOfDay().then((fresh) async {
      await _apodCaching.cacheApod(fresh);
    }).catchError((_) {
    }).whenComplete(() {
      _isBackgroundFetchRunning = false;
    });
  }
}