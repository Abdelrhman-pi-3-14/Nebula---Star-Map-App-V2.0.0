// data/local/cache/hubble_cache.dart
import 'package:hive/hive.dart';
import 'package:nebula/data/remote/image_model.dart';

part '../mappers/hubble_cache.g.dart';

@HiveType(typeId: 2)
class HubblePhotoCacheModel extends HiveObject {
  @HiveField(0)
  final int photoId;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final ImageModel image;

  @HiveField(4)
  final String dateTaken;

  @HiveField(5)
  final int height;

  @HiveField(6)
  final int width;

  @HiveField(7)
  final String license;

  @HiveField(8)
  final int albumId;

  @HiveField(9)
  final String albumName;

  @HiveField(10)
  final String pageUrl;

  @HiveField(11)
  final String tags;

  HubblePhotoCacheModel({
    required this.photoId,
    required this.title,
    required this.description,
    required this.image,
    required this.dateTaken,
    required this.height,
    required this.width,
    required this.license,
    required this.albumId,
    required this.albumName,
    required this.pageUrl,
    required this.tags,
  });

  factory HubblePhotoCacheModel.fromJson(Map<String, dynamic> json) {
    return HubblePhotoCacheModel(
      photoId: json['photo_id'] ?? 0,
      title: json['photo_title'] ?? '',
      description: json['photo_description'] ?? '',
      image: ImageModel.fromJson(json['photo_url_m'] ?? {}),
      dateTaken: json['photo_date_taken'] ?? '',
      height: (json['photo_height'] as num?)?.toInt() ?? 0,
      width: (json['photo_width'] as num?)?.toInt() ?? 0,
      license: json['photo_license'] ?? '',
      albumId: json['album_id'] ?? 0,
      albumName: json['album_name_tags'] ?? '',
      pageUrl: json['url'] ?? '',
      tags: json['tags'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'photo_id': photoId,
      'photo_title': title,
      'photo_description': description,
      'photo_url_m': image.toJson(),
      'photo_date_taken': dateTaken,
      'photo_height': height,
      'photo_width': width,
      'photo_license': license,
      'album_id': albumId,
      'album_name_tags': albumName,
      'url': pageUrl,
      'tags': tags,
    };
  }
}
