// business_logic/cubit/stars_cubit/constellations_bloc_state.dart
part of 'constilation_bloc_cubit.dart';

sealed class ConstilationBlocState extends Equatable {
  const ConstilationBlocState();

  @override
  List<Object> get props => [];
}

final class ConstilationBlocInitial extends ConstilationBlocState {}

final class ConstilationBlocLoading extends ConstilationBlocState {}

final class ConstilationBlocLoaded extends ConstilationBlocState {
  final List<ConstellationModel> constellations;

  const ConstilationBlocLoaded(this.constellations);

  @override
  List<Object> get props => [constellations];
}

final class ConstilationBlocError extends ConstilationBlocState {
  final String message;

  const ConstilationBlocError(this.message);

  @override
  List<Object> get props => [message];
}
