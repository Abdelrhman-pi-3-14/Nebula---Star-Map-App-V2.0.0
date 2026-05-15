// business_logic/cubit/nasa_cubit/nasa_cubit.dart
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:nebula/data/remote/nasa_api_model.dart';
import 'package:nebula/data/repositories/nasa_api_repo.dart';

part 'nasa_cubit_state.dart';

class NasaCubit extends Cubit<NasaCubitState> {
  final NasaApiRepo repo;

  NasaCubit(this.repo) : super(NasaCubitInitial());

  Future<void> getTodaysPic() async {
    emit(NasaCubitLoading());
 
    try{
      if(await repo.hasCachedApod()) {
        final cached = await repo.getTodayApod();
        if (cached != null) {
          emit(NasaCubitLoaded(cached));
          return;
        }
      }
      final fresh = await repo.fetchForFirstTime();
      emit(NasaCubitLoaded(fresh));
        } catch (e) {
      emit(NasaCubitError("Failed to load cached data: ${e.toString()}"));
      debugPrint('Cache retrieval failed: ${e.toString()}');
    }
  }


  Future<void> refresh() async {
    emit(NasaCubitLoading());
    try {
      final data = await repo.refreshApod();

      if (data == null) {
        emit(const NasaCubitError("No data found"));
        return;
      }
      emit(NasaCubitLoaded(data));
    } catch (e) {
      emit(NasaCubitError(e.toString()));
    }
  }
}
