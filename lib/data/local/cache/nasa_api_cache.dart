// data/local/cache/nasa_api_cache.dart
import 'package:hive/hive.dart';

part '../mappers/nasa_api_cache.g.dart';

@HiveType(typeId: 3)
class ApodModelCaching extends HiveObject {
  @HiveField(0)
  final String copyright;

  @HiveField(1)
  final String date;

  @HiveField(2)
  final String explanation;

  @HiveField(3)
  final String hdUrl;

  @HiveField(4)
  final String mediaType;

  @HiveField(5)
  final String serviceVersion;

  @HiveField(6)
  final String title;

  @HiveField(7)
  final String url;

  ApodModelCaching({
    required this.copyright,
    required this.date,
    required this.explanation,
    required this.hdUrl,
    required this.mediaType,
    required this.serviceVersion,
    required this.title,
    required this.url,
  });

  factory ApodModelCaching.fromJson(Map<String, dynamic> json) {
    return ApodModelCaching(
      copyright: json['copyright'] ?? '',
      date: json['date'] ?? '',
      explanation: json['explanation'] ?? '',
      hdUrl: json['hdurl'] ?? '',
      mediaType: json['media_type'] ?? '',
      serviceVersion: json['service_version'] ?? '',
      title: json['title'] ?? '',
      url: json['url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'copyright': copyright,
      'date': date,
      'explanation': explanation,
      'hdurl': hdUrl,
      'media_type': mediaType,
      'service_version': serviceVersion,
      'title': title,
      'url': url,
    };
  }
}
