import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../core/utils/failure.dart';
import '../../../../core/utils/logger.dart';
import '../../data/auth_repository.dart';
part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(this._repository) : super(const AuthState.initial()) {
    on<AuthStarted>(_onStarted);
    on<GoogleLoginRequested>(_onGoogleLogin);
    on<LoginRequested>(_onLogin);
    on<SignupRequested>(_onSignup);
  }

  final AuthRepository _repository;
  final _secure = const FlutterSecureStorage();

  // ---------------------------------------------------------------------------
  // APP START
  // ---------------------------------------------------------------------------
  Future<void> _onStarted(
    AuthStarted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());

    try {
      await _repositoryCall();
      emit(const AuthState.success());
    } catch (e, st) {
      AppLogger.error('AuthBloc AuthStarted error', e, st);
      emit(const AuthState.failure(Failure("Initialization failed.")));
    }
  }

  // ---------------------------------------------------------------------------
  // GOOGLE LOGIN
  // ---------------------------------------------------------------------------
  Future<void> _onGoogleLogin(
    GoogleLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());

    final result = await _repository.googleLogin(event.idToken);

    if (result.isSuccess) {
      await _secure.write(key: "access_token", value: result.data!);
      emit(const AuthState.success());
    } else {
      final error = result.error!;
      emit(AuthState.failure(Failure(error.message, code: error.code)));
    }
  }

  // ---------------------------------------------------------------------------
  // EMAIL / PASSWORD LOGIN
  // ---------------------------------------------------------------------------
  Future<void> _onLogin(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());

    final result = await _repository.login(event.email, event.password);

    if (result.isSuccess) {
      await _secure.write(key: "access_token", value: result.data!);
      emit(const AuthState.success());
    } else {
      final error = result.error!;
      emit(AuthState.failure(Failure(error.message, code: error.code)));
    }
  }

  // ---------------------------------------------------------------------------
  // SIGNUP
  // ---------------------------------------------------------------------------
  Future<void> _onSignup(
    SignupRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());

    final result = await _repository.signup(
      name: event.name,
      email: event.email,
      mobile: event.mobile,
      password: event.password,
    );

    if (result.isSuccess) {
      await _secure.write(key: "access_token", value: result.data!);
      emit(const AuthState.success());
    } else {
      final error = result.error!;
      emit(AuthState.failure(Failure(error.message, code: error.code)));
    }
  }

  Future<void> _repositoryCall() async {
    // future expansion (auto refresh token, check login, etc.)
  }
}
