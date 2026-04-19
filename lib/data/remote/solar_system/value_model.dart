// data/remote/solar_system/value_model.dart
class Volume {
  final double? volValue;
  final int? volExponent;

  Volume({this.volValue, this.volExponent});

  factory Volume.fromJson(Map<String, dynamic> json) {
    return Volume(
      volValue: (json['volValue'] as num?)?.toDouble(),
      volExponent: json['volExponent'],
    );
  }

  Map<String, dynamic> toJson() => {
        'volValue': volValue,
        'volExponent': volExponent,
      };
}