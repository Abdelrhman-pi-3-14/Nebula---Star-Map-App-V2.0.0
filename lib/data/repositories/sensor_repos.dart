// data/repositories/sensor_repos.dart
import 'package:nebula/data/services/local/sensors/location_service.dart';
import 'package:nebula/data/services/local/sensors/oreintation_service.dart';

class SensorRepository {
  final LocationServices _locationService = LocationServices();
  
  Future<(double lat, double lng)> fetchLocation() async {
    final result = await _locationService.getCurrentLocation();
    return (result['latitude']!, result['longitude']!);
  }


  Future<String> fetchUtcTime() async {
    await Future.delayed(const Duration(seconds: 1)); 
    return DateTime.now().toUtc().toIso8601String();
  }

  Stream<OrientationData> get orientationStream => OrientationService.orientationStream;
}