// data/services/local/sensors/oreintation_service.dart
import 'package:flutter/services.dart';

class OrientationService {
  static const EventChannel _channel = EventChannel('nebula/orientation');

  static Stream<OrientationData> get orientationStream {
    return _channel.receiveBroadcastStream().map((event) {
      final map = Map<String, dynamic>.from(event);
      return OrientationData(
        azimuth: map['azimuth'] as double,
        pitch: map['pitch'] as double,
        roll: map['roll'] as double,
        qx: map['qx'] as double,
        qy: map['qy'] as double,
        qz: map['qz'] as double,
        qw: map['qw'] as double,
      );
    });
  }
}

class OrientationData {
  final double azimuth, pitch, roll, qx, qy, qz, qw;
  OrientationData({
    required this.azimuth,
    required this.pitch,
    required this.roll,
    required this.qx,
    required this.qy,
    required this.qz,
    required this.qw,
  });
}