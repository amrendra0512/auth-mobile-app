
part of 'home_bloc.dart';

class HomeState {
  final bool isLoading;
  final bool isSuccess;
  final Failure? failure;

  const HomeState._({
    required this.isLoading,
    required this.isSuccess,
    this.failure,
  });

  const HomeState.initial()
      : this._(isLoading: false, isSuccess: false);

  const HomeState.loading()
      : this._(isLoading: true, isSuccess: false);

  const HomeState.success()
      : this._(isLoading: false, isSuccess: true);

  const HomeState.failure(Failure failure)
      : this._(isLoading: false, isSuccess: false, failure: failure);
}
