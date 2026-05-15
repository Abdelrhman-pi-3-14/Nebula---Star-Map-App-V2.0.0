// data/services/local/caching/nasa_caching.dart
import 'package:hive/hive.dart';
import 'package:nebula/data/local/cache/nasa_api_cache.dart';
import 'package:nebula/data/remote/nasa_api_model.dart';

class NasaApiCaching {
  final Box<ApodModelCaching> _apodBox;
  final Box _metaBox; 

  NasaApiCaching(this._apodBox, this._metaBox);


  bool isReady() => _apodBox.isOpen && _metaBox.isOpen;


  Future<void> cacheApod(ApodModel model) async {
    final cacheModel = ApodModelCaching(
      copyright: model.copyright ?? 'Unknown',
      date: model.date,
      explanation: model.explanation,
      hdUrl: model.hdUrl ?? '',
      mediaType: model.mediaType,
      serviceVersion: model.serviceVersion,
      title: model.title,
      url: model.url,
    );
    await _apodBox.put('today', cacheModel);
    await _metaBox.put('lastFetchTime', DateTime.now());
  }
  

  Future<ApodModel?> getTodayApod() async {
    final cached = _apodBox.get('today');
    if (cached == null) return null;
    return ApodModel(
      copyright: cached.copyright,
      date: cached.date,
      explanation: cached.explanation,
      hdUrl: cached.hdUrl,
      mediaType: cached.mediaType,
      serviceVersion: cached.serviceVersion,
      title: cached.title,
      url: cached.url,
    );
  }

  Future<DateTime?> getLastFetchTime() async {
    return _metaBox.get('lastFetchTime');
  }
}

