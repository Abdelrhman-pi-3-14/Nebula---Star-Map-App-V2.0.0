// data/remote/solar_system/around_planet.dart
class AroundPlanet {
  final String? planet;
  final String? rel;

  AroundPlanet({this.planet, this.rel});

  factory AroundPlanet.fromJson(Map<String, dynamic> json) {
    return AroundPlanet(
      planet: json['planet'],
      rel: json['rel'],
    );
  }

  Map<String, dynamic> toJson() => {
        'planet': planet,
        'rel': rel,
      };
}