// data/services/local/sensors/location_service.dart
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';

class LocationServices {
  static const MethodChannel _channel = MethodChannel("nebula/location");
  
  // Cancellation flag
  bool _isCancelled = false;

  /// Cancels the current location request
  void cancel() {
    _isCancelled = true;
    debugPrint("Location request cancelled");
  }

  /// Returns a Future that completes with location or never completes if cancelled.
  /// Throws an exception if cancelled.
  Future<Map<String, double>> getCurrentLocation() async {
    _isCancelled = false;

    // 1. Keep requesting until permission is granted or cancelled
    while (await Permission.location.status != PermissionStatus.granted) {
      if (_isCancelled) throw CancellationException("Location request cancelled");
      await Permission.location.request();
      await Future.delayed(const Duration(milliseconds: 500));
    }

    // 2. Keep waiting until GPS is enabled or cancelled (no UI, just waiting)
    while (!(await Permission.location.serviceStatus.isEnabled)) {
      if (_isCancelled) throw CancellationException("Location request cancelled");
      // Wait 1 second then check again – UI will handle showing a dialog
      await Future.delayed(const Duration(seconds: 1));
    }

    // 3. Fetch location with retries
    while (true) {
      if (_isCancelled) throw CancellationException("Location request cancelled");
      try {
        final dynamic result = await _channel.invokeMethod('getLocation');
        if (result is Map && result['latitude'] != null && result['longitude'] != null) {
          final latitude = (result['latitude'] as num).toDouble();
          final longitude = (result['longitude'] as num).toDouble();
          debugPrint("Location obtained: $latitude, $longitude");
          return {'latitude': latitude, 'longitude': longitude};
        }
      } on PlatformException catch (e) {
        debugPrint("Location fetch error: ${e.message}, retrying...");
      } catch (e) {
        debugPrint("Unexpected error: $e, retrying...");
      }
      await Future.delayed(const Duration(seconds: 1));
    }
  }
}

class CancellationException implements Exception {
  final String message;
  CancellationException(this.message);
  @override String toString() => "CancellationException: $message";
}