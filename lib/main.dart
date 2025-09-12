import 'package:flutter/material.dart';
//import 'package:app_project/widgets/splash_screen.dart';
//import 'package:app_project/widgets/login_page.dart';
import 'package:app_project/widgets/sign_up_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //home: SplashScreenWidget(),
      //home: LogInPage()
      home: SignUpPage()
    );
  }
}


