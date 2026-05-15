// data/remote/nasa_api_model.dart
class ApodModel {
  final String? copyright;
  final String date;
  final String explanation;
  final String? hdUrl;
  final String mediaType;
  final String serviceVersion;
  final String title;
  final String url;

  ApodModel({
    this.copyright,
    required this.date,
    required this.explanation,
    this.hdUrl,
    required this.mediaType,
    required this.serviceVersion,
    required this.title,
    required this.url,
  });

  factory ApodModel.fromJson(Map<String, dynamic> json) {
    return ApodModel(
      copyright: json['copyright'],
      date: json['date'] ?? '',
      explanation: json['explanation'] ?? '',
      hdUrl: json['hdurl'],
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