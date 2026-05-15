// business_logic/cubit/nasa_cubit/nasa_cubit_state.dart
part of 'nasa_cubit.dart';

sealed class NasaCubitState extends Equatable {
  const NasaCubitState();

  @override
  List<Object> get props => [];
}

final class NasaCubitInitial extends NasaCubitState {}

final class NasaCubitLoading extends NasaCubitState {}

final class NasaCubitLoaded extends NasaCubitState {
  final ApodModel apod;

  const NasaCubitLoaded(this.apod);

  @override
  List<Object> get props => [apod];
}

final class NasaCubitError extends NasaCubitState {
  final String message;

  const NasaCubitError(this.message);

  @override
  List<Object> get props => [message];
}
