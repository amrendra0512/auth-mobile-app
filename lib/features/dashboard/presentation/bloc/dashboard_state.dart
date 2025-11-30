
part of 'dashboard_bloc.dart';

class DashboardState {
  final bool isLoading;
  final bool isSuccess;
  final Failure? failure;

  const DashboardState._({
    required this.isLoading,
    required this.isSuccess,
    this.failure,
  });

  const DashboardState.initial()
      : this._(isLoading: false, isSuccess: false);

  const DashboardState.loading()
      : this._(isLoading: true, isSuccess: false);

  const DashboardState.success()
      : this._(isLoading: false, isSuccess: true);

  const DashboardState.failure(Failure failure)
      : this._(isLoading: false, isSuccess: false, failure: failure);
}
