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
      thumbnail: json['thumbnail'],
      filename: json['filename'],
      format: json['format'],
      width: json['width'],
      mimetype: json['mimetype'],
      etag: json['etag'],
      id: json['id'],
      lastSynchronized: json['last_synchronized'],
      colorSummary: List<String>.from(json['color_summary']),
      height: json['height'],
      url: json['url'],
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