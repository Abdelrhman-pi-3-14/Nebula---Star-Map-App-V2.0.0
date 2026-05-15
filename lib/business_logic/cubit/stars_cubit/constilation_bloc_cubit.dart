// business_logic/cubit/stars_cubit/constilation_bloc_cubit.dart
import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:equatable/equatable.dart';
import 'package:nebula/data/remote/constaltions_model.dart';
import 'package:nebula/data/repositories/star_constellations.dart';

part 'constellations_bloc_state.dart';

class ConstilationBlocCubit extends Cubit<ConstilationBlocState> {
  final ConstellationsRepo repo;

  ConstilationBlocCubit(this.repo) : super(ConstilationBlocInitial());

  Future<void> fetchConstilations() async {
    emit(ConstilationBlocLoading());

    try {
      if (await repo.hasCachedConstellations()) {
        final cached = await repo.getConstellations();

        if (cached.isNotEmpty) {
          emit(ConstilationBlocLoaded(cached));
          return;
        }
      }

      final fresh = await repo.getConstellations();

      if (fresh.isNotEmpty) {
        emit(ConstilationBlocLoaded(fresh));
      } else {
        emit(const ConstilationBlocError("No fresh constellation data found"));
      }
    } catch (e) {
      emit(ConstilationBlocError("Failed to load constellations: ${e.toString()}"));
      debugPrint('Constellation error: ${e.toString()}');
    }
  }
}