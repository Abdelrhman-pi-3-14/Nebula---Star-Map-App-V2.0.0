// business_logic/cubit/hubble_cubit/hubble_state.dart
part of 'hubble_cubit.dart';

sealed class HubbleState extends Equatable {
  const HubbleState();

  @override
  List<Object> get props => [];
}

final class HubbleInitial extends HubbleState {}

final class HubbleLoading extends HubbleState {}

final class HubbleLoaded extends HubbleState {
  final List<HubblePhotoModel> photos;

  const HubbleLoaded(this.photos);

  @override
  List<Object> get props => [photos ];
}

final class HubbleError extends HubbleState {
  final String message;

  const HubbleError(this.message);

  @override
  List<Object> get props => [message];
} 
