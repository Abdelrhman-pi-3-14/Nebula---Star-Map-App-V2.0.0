// data/local/shared_prefrences/shared_prefrences.dart
import 'package:shared_preferences/shared_preferences.dart';

class UserSharedPrefs {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static SharedPreferences get _instance => _prefs!;

  static const String _kUsername = 'username';
  static const String _kLat = 'latitude';
  static const String _kLng = 'longitude';
  static const String _kTime = 'time';
  static const String _kHasSound = 'hasSound';

  static String? get userName => _instance.getString(_kUsername);
  static String? get latitude => _instance.getString(_kLat);
  static String? get longitude => _instance.getString(_kLng);
  static String? get time => _instance.getString(_kTime);
  static bool get hasSound => _instance.getBool(_kHasSound) ?? true;

  static Future<void> updateName(String name) async {
    await _instance.setString(_kUsername, name);
  }

  static Future<void> updateLatitude(String lat) async {
    await _instance.setString(_kLat, lat);
  }

  static Future<void> updateLongitude(String lng) async {
    await _instance.setString(_kLng, lng);
  }

  static Future<void> updateTime(String time) async {
    await _instance.setString(_kTime, time);
  }

  static Future<void> updateHasSound(bool hasSound) async {
    await _instance.setBool(_kHasSound, hasSound);
  }

  static Future<void> setUser({
    required String name,
    required String lat,
    required String lng,
    required String time,
    required bool hasSound,
  }) async {
    await _instance.setString(_kUsername, name);
    await _instance.setString(_kLat, lat);
    await _instance.setString(_kLng, lng);
    await _instance.setString(_kTime, time);
    await _instance.setBool(_kHasSound, hasSound);
  }

  static Future<void> clear() async => await _instance.clear();
}
