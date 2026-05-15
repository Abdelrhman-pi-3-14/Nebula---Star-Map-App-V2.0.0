// data/remote/image_model.dart
class ImageModel {
  final bool thumbnail;
  final String filename;
  final String format;
  final int width;
  final String mimetype;
  final String etag;
  final String id;
  final String lastSynchronized;
  final List<String> colorSummary;
  final int height;
  final String url;

  ImageModel({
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

  factory ImageModel.fromJson(Map<String, dynamic> json) {
    return ImageModel(
      thumbnail: json['thumbnail'] as bool? ?? false,
      filename: json['filename'] as String? ?? '',
      format: json['format'] as String? ?? '',
      width: (json['width'] as num?)?.toInt() ?? 0,
      mimetype: json['mimetype'] as String? ?? '',
      etag: json['etag'] as String? ?? '',
      id: json['id'] as String? ?? '',
      lastSynchronized: json['last_synchronized'] as String? ?? '',
      colorSummary: (json['color_summary'] as List?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      height: (json['height'] as num?)?.toInt() ?? 0,
      url: json['url'] as String? ?? '',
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