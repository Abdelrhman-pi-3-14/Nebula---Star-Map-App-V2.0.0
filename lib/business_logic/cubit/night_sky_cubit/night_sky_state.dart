// business_logic/cubit/night_sky_cubit/night_sky_state.dart
part of 'night_sky_cubit.dart';

abstract class NightSkyState extends Equatable {
  const NightSkyState();
  @override
  List<Object?> get props => [];
}

class NightSkyInitial extends NightSkyState {}

class NightSkyLoading extends NightSkyState {}

class NightSkySuccess extends NightSkyState {
  final double latitude;
  final double longitude;
  final String utcTimeIso;
  const NightSkySuccess(
      {required this.latitude,
      required this.longitude,
      required this.utcTimeIso});
  @override
  List<Object?> get props => [latitude, longitude, utcTimeIso];
}

class NightSkyError extends NightSkyState {
  final String message;
  const NightSkyError(this.message);
  @override
  List<Object?> get props => [message];
}
