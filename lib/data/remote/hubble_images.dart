// data/remote/hubble_images.dart
import 'package:nebula/data/remote/image_model.dart';

class HubblePhotoModel {
  final int photoId;
  final String title;
  final String description;
  final ImageModel image;
  final String dateTaken;
  final int height;
  final int width;
  final String license;
  final int albumId;
  final String albumName;
  final String pageUrl;
  final String tags;

  const HubblePhotoModel({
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

  factory HubblePhotoModel.fromJson(Map<String, dynamic> json) {
    return HubblePhotoModel(
      photoId: (json['photo_id'] as num?)?.toInt() ?? 0,
      title: (json['photo_title'] as String?) ?? '',
      description: (json['photo_description'] as String?) ?? '',
      image: ImageModel.fromJson(json['photo_url_m'] ?? {}),
      dateTaken: (json['photo_date_taken'] as String?) ?? '',
      height: (json['photo_height'] as num?)?.toInt() ?? 0,
      width: (json['photo_width'] as num?)?.toInt() ?? 0,
      license: (json['photo_license'] as String?) ?? '',
      albumId: (json['album_id'] as num?)?.toInt() ?? 0,
      albumName: (json['album_name_tags'] as String?) ?? '',
      pageUrl: (json['url'] as String?) ?? '',
      tags: (json['tags'] as String?) ?? '',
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