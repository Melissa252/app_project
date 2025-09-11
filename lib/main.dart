import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 69, 31, 123),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top :240.0), 
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 32.0),
                              child: Image.asset(
                                  'assets/images/white_logo.png',
                                  height: 44,
                                  width: 158,
                                ),
                            ),
              
                            Text(
                              'Bazar.',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Roboto',
                                fontSize: 31.55,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
              ),
 
              Padding(
                padding: const EdgeInsets.only(right: 80.0),
                child: Image.asset(
                    'assets/images/logo.png', 
                     width: 400, 
                     height: 315.86,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

