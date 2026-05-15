// business_logic/cubit/hubble_cubit/hubble_cubit.dart
import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:equatable/equatable.dart';
import 'package:nebula/data/remote/hubble_images.dart';
import 'package:nebula/data/repositories/hubble_repo.dart';

part 'hubble_state.dart';

class HubbleCubit extends Cubit<HubbleState> {
  final HubbleRepo repo;

  HubbleCubit(this.repo) : super(HubbleInitial());

  Future<void> getHubblePhotos() async {
    emit(HubbleLoading());

    try {
      if (await repo.hasCachedPhotos()) {
        final cached = await repo.getHubblePhotos();
        if (cached.isNotEmpty) {
          emit(HubbleLoaded(cached));
          return;
        }
      }

      final fresh = await repo.getHubblePhotos();
      if (fresh.isNotEmpty) {
        emit(HubbleLoaded(fresh));
      } else {
        emit(const HubbleError("No fresh Hubble data found"));
      }
    } catch (e) {
      emit(HubbleError("Failed to load Hubble data: ${e.toString()}"));
      debugPrint('Hubble error: ${e.toString()}');
    }
  }
}