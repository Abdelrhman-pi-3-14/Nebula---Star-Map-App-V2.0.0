// data/remote/solar_system/mass_model.dart
class Mass {
  final double? massValue;
  final int? massExponent;

  Mass({this.massValue, this.massExponent});

  factory Mass.fromJson(Map<String, dynamic> json) {
    return Mass(
      massValue: (json['massValue'] as num?)?.toDouble(),
      massExponent: json['massExponent'],
    );
  }

  Map<String, dynamic> toJson() => {
        'massValue': massValue,
        'massExponent': massExponent,
      };
}