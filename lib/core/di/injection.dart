import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:q_hub_mobile/core/constants/api_helper.dart';

import '../../features/auth/data/auth_repository.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';

import '../../features/home/data/home_repository.dart';
import '../../features/home/presentation/bloc/home_bloc.dart';

import '../../features/otp/data/otp_repository.dart';
import '../../features/otp/presentation/bloc/otp_bloc.dart';
import '../../features/dashboard/data/dashboard_repository.dart';
import '../../features/dashboard/presentation/bloc/dashboard_bloc.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // ---------------------------------------------------------------------------
  // 1️⃣ Dio Client
  // ---------------------------------------------------------------------------
  sl.registerLazySingleton<Dio>(
    () => Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
      ),
    ),
  );

  // ---------------------------------------------------------------------------
  // 2️⃣ Repositories
  // ---------------------------------------------------------------------------
  sl.registerLazySingleton<AuthRepository>(() => AuthRepository());
  sl.registerLazySingleton<HomeRepository>(() => HomeRepositoryImpl());
  sl.registerLazySingleton<OtpRepository>(() => OtpRepositoryImpl());
  sl.registerLazySingleton<DashboardRepository>(
    () => DashboardRepositoryImpl(),
  );

  // ---------------------------------------------------------------------------
  // 3️⃣ Blocs
  // ---------------------------------------------------------------------------
  sl.registerFactory<AuthBloc>(() => AuthBloc(sl()));
  sl.registerFactory<HomeBloc>(() => HomeBloc(sl()));

  // FIXED: OtpBloc takes NO argument now
  sl.registerFactory<OtpBloc>(() => OtpBloc());

  sl.registerFactory<DashboardBloc>(() => DashboardBloc(sl()));
}
