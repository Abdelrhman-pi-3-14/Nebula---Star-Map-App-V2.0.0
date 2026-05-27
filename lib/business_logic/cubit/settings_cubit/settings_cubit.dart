import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:nebula/data/local/shared_prefrences/shared_prefrences.dart';

part 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(SettingsState.initial());

  void updateName(String newName) async {
    await UserSharedPrefs.updateName(newName);
    emit(state.copyWith(username: newName));
  }

  void updateHasSound(bool hasSound) async {
    await UserSharedPrefs.updateHasSound(hasSound);
    emit(state.copyWith(hasSound: hasSound));
  }

  void updateLocation(double lat, double lng) async {
    await UserSharedPrefs.updateLatitude(lat.toString());
    await UserSharedPrefs.updateLongitude(lng.toString());
    emit(state.copyWith(latitude: lat, longitude: lng));
  }

  void updateTime(String time) async {
    await UserSharedPrefs.updateTime(time);
    emit(state.copyWith(time: time));
  }
}
