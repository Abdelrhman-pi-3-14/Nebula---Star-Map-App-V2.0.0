// business_logic/cubit/night_sky_cubit/night_sky_cubit.dart
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:nebula/data/repositories/sensor_repos.dart';

part 'night_sky_state.dart';

class NightSkyCubit extends Cubit<NightSkyState> {
  final SensorRepository _repository;

  NightSkyCubit({required SensorRepository repository})
      : _repository = repository,
        super(NightSkyInitial());

  /// Called when screen opens – fetch location + time once.
  Future<void> loadInitialData() async {
    emit(NightSkyLoading());
    try {
      final (lat, lng) = await _repository.fetchLocation();
      final utcTime = await _repository.fetchUtcTime();
      emit(NightSkySuccess(latitude: lat, longitude: lng, utcTimeIso: utcTime));
    } catch (e) {
      emit(NightSkyError(e.toString()));
    }
  }

  /// Called when user manually requests location update.
  Future<void> refreshLocation() async {
    if (state is! NightSkySuccess) return;
    try {
      final (lat, lng) = await _repository.fetchLocation();
      final currentState = state as NightSkySuccess;
      emit(NightSkySuccess(
        latitude: lat,
        longitude: lng,
        utcTimeIso: currentState.utcTimeIso,
      ));
    } catch (e) {
      emit(NightSkyError(e.toString()));
    }
  }
}