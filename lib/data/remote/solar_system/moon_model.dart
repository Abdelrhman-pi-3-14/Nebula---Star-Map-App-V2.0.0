// data/remote/solar_system/moon_model.dart
class Moon {
  final String? moon;
  final String? rel;

  Moon({this.moon, this.rel});

  factory Moon.fromJson(Map<String, dynamic> json) {
    return Moon(
      moon: json['moon'],
      rel: json['rel'],
    );
  }

  Map<String, dynamic> toJson() => {
        'moon': moon,
        'rel': rel,
      };
}