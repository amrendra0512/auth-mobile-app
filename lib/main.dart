import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:q_hub_mobile/core/di/injection.dart';
import 'package:q_hub_mobile/core/encryption/aes_service.dart';
import 'package:q_hub_mobile/core/encryption/secure_key_service.dart';
import 'package:q_hub_mobile/core/router/app_router.dart';
import 'package:q_hub_mobile/core/theme/app_theme.dart';
import 'package:q_hub_mobile/core/localization/app_localizations.dart';
import 'package:q_hub_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:q_hub_mobile/features/home/presentation/bloc/home_bloc.dart';
import 'package:q_hub_mobile/features/otp/presentation/bloc/otp_bloc.dart';
import 'package:q_hub_mobile/features/dashboard/presentation/bloc/dashboard_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize env file
  await dotenv.load(fileName: "assets/env/.env");
  // 2. Move all .env → SecureStorage
  await SecureEnv.init();
  // 3. Prepare AES encryption service
  await AesGcmService.I.init();
  // Initialize dependency injection
  await initDependencies();

  // Set up the global app router
  final appRouter = AppRouter();

  runApp(MyApp(appRouter: appRouter));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.appRouter});

  final AppRouter appRouter;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (_) => sl<AuthBloc>()),
        BlocProvider<HomeBloc>(create: (_) => sl<HomeBloc>()),
        BlocProvider<OtpBloc>(create: (_) => sl<OtpBloc>()),
        BlocProvider<DashboardBloc>(create: (_) => sl<DashboardBloc>()),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Q-Hub Mobile',
        theme: AppTheme.light,
        routerDelegate: appRouter.delegate(),
        routeInformationParser: appRouter.defaultRouteParser(),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('en'),
          Locale('hi'),
        ],
      ),
    );
  }
}
