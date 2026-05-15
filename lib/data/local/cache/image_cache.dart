// data/local/cache/image_cache.dart
import 'package:hive/hive.dart';

part '../mappers/image_cache.g.dart';

@HiveType(typeId: 1)
class ImageModelCache extends HiveObject {
  @HiveField(0)
  final bool thumbnail;

  @HiveField(1)
  final String filename;

  @HiveField(2)
  final String format;

  @HiveField(3)
  final int width;

  @HiveField(4)
  final String mimetype;

  @HiveField(5)
  final String etag;

  @HiveField(6)
  final String id;

  @HiveField(7)
  final String lastSynchronized;

  @HiveField(8)
  final List<String> colorSummary;

  @HiveField(9)
  final int height;

  @HiveField(10)
  final String url;

  ImageModelCache({
    required this.thumbnail,
    required this.filename,
    required this.format,
    required this.width,
    required this.mimetype,
    required this.etag,
    required this.id,
    required this.lastSynchronized,
    required this.colorSummary,
    required this.height,
    required this.url,
  });

  factory ImageModelCache.fromJson(Map<String, dynamic> json) {
    return ImageModelCache(
      thumbnail: json['thumbnail'] ?? false,
      filename: json['filename'] ?? '',
      format: json['format'] ?? '',
      width: (json['width'] as num?)?.toInt() ?? 0,
      mimetype: json['mimetype'] ?? '',
      etag: json['etag'] ?? '',
      id: json['id'] ?? '',
      lastSynchronized: json['last_synchronized'] ?? '',
      colorSummary: List<String>.from(json['color_summary'] ?? []),
      height: (json['height'] as num?)?.toInt() ?? 0,
      url: json['url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'thumbnail': thumbnail,
      'filename': filename,
      'format': format,
      'width': width,
      'mimetype': mimetype,
      'etag': etag,
      'id': id,
      'last_synchronized': lastSynchronized,
      'color_summary': colorSummary,
      'height': height,
      'url': url,
    };
  }
}