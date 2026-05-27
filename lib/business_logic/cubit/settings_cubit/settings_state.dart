part of 'settings_cubit.dart';

class SettingsState extends Equatable {
  final String username;
  final bool hasSound;
  final double latitude;
  final double longitude;
  final String? time;

  const SettingsState({
    required this.username,
    required this.hasSound,
    required this.latitude,
    required this.longitude,
    this.time,
  });

  factory SettingsState.initial() {
    return SettingsState(
      username: UserSharedPrefs.userName ?? 'Aboelhassan',
      hasSound: UserSharedPrefs.hasSound,
      latitude: double.tryParse(UserSharedPrefs.latitude ?? '0.0') ?? 0.0,
      longitude: double.tryParse(UserSharedPrefs.longitude ?? '0.0') ?? 0.0,
      time: UserSharedPrefs.time,
    );
  }

  SettingsState copyWith({
    String? username,
    bool? hasSound,
    double? latitude,
    double? longitude,
    String? time,
  }) {
    return SettingsState(
      username: username ?? this.username,
      hasSound: hasSound ?? this.hasSound,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      time: time ?? this.time,
    );
  }

  @override
  List<Object?> get props => [username, hasSound, latitude, longitude, time];
}
