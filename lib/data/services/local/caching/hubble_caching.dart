// data/services/local/caching/hubble_caching.dart
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:nebula/data/local/cache/hubble_cache.dart';
import 'package:nebula/data/remote/hubble_images.dart';

class HubbleCaching {
  final Box<List<HubblePhotoCacheModel>> box;
  HubbleCaching(this.box);

  bool  isReady() => box.isOpen;
  bool  hasCache() => box.isNotEmpty;

  Future<void> cachePhotos(List<HubblePhotoModel> models) async {
    try {
      if (models.isEmpty) {
        return;
      } else {
        box.clear();
        final cacheModels = models.map((model) {
          return HubblePhotoCacheModel(
            photoId: model.photoId,
            title: model.title,
            description: model.description,
            image: model.image,
            dateTaken: model.dateTaken,
            height: model.height,
            width: model.width,
            license: model.license,
            albumId: model.albumId,
            albumName: model.albumName,
            pageUrl: model.pageUrl,
            tags: model.tags,
          );
        }).toList();
        await box.add(cacheModels);
      }
    } catch (e) {
      debugPrint('Error caching photos: $e');
    }
  }

  Future<List<HubblePhotoModel>> hubbleCachedPhotos() async {
    try {
      if (!box.isOpen) {
        debugPrint('Hive box is not open');
        return [];
      } else if (box.isEmpty) {
        debugPrint('No cached photos found');
        return [];
      } else {
        final cacheModels = box.get(0);
        return cacheModels
                ?.map(
                  (model) => HubblePhotoModel(
                    photoId: model.photoId,
                    title: model.title,
                    description: model.description,
                    image: model.image,
                    dateTaken: model.dateTaken,
                    height: model.height,
                    width: model.width,
                    license: model.license,
                    albumId: model.albumId,
                    albumName: model.albumName,
                    pageUrl: model.pageUrl,
                    tags: model.tags,
                  ),
                )
                .toList() ??
            [];
      }
    } catch (e) {
      debugPrint('Error retrieving cached photos: $e');
      return [];
    }
  }
}
