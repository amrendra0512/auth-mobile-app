part of 'auth_bloc.dart';

class AuthState {
  final bool isLoading;
  final bool isSuccess;
  final Failure? failure;

  const AuthState({
    required this.isLoading,
    required this.isSuccess,
    this.failure,
  });

  // ---------------- GETTERS ----------------
  bool get isFailure => failure != null;

  // ---------------- INITIAL ----------------
  const AuthState.initial()
      : isLoading = false,
        isSuccess = false,
        failure = null;

  // ---------------- LOADING ----------------
  const AuthState.loading()
      : isLoading = true,
        isSuccess = false,
        failure = null;

  // ---------------- SUCCESS ----------------
  const AuthState.success()
      : isLoading = false,
        isSuccess = true,
        failure = null;

  // ---------------- FAILURE ----------------
  const AuthState.failure(Failure f)
      : isLoading = false,
        isSuccess = false,
        failure = f;
}
