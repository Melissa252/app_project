import 'package:flutter/material.dart';
import 'package:app_project/pages/login_page.dart';
import 'package:app_project/pages/sign_up_page.dart';
import 'package:app_project/pages/splash_screen.dart';
import 'package:app_project/pages/home_page.dart';

class AppPaths {
  static const String splash = '/';
  static const String login = '/login';
  static const String signUp = '/signup';
  static const String home = '/home';

  static Map<String, WidgetBuilder> paths = {
    splash: (context) => const SplashScreenWidget(),
    login: (context) => const LogInPage(),
    signUp: (context) => const SignUpPage(),
    home: (context) => const HomePage(),
  };
}