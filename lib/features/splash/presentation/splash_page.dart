
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/router/app_router.dart';

@RoutePage()
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  @override
  void initState() {
    super.initState();
    next();
  }

  Future<void> next() async {
    await Future.delayed(const Duration(seconds: 2));
    final prefs = await SharedPreferences.getInstance();
    final logged = prefs.getBool("is_logged_in") ?? false;

    if(!mounted) return;

    if(logged) {
      context.router.replace(const HomeRoute());
    } else {
      context.router.replace(const AuthRoute());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children:[
            Image.asset("assets/mipmap-xxxhdpi/ic_launcher.png",width:120,height:120),
            const SizedBox(height:20),
            const CircularProgressIndicator()
          ]
        )
      )
    );
  }
}
