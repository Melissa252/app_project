import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:app_project/navigation/app_paths.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://fibhptrfoqykdpvnlggm.supabase.co', 
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZpYmhwdHJmb3F5a2Rwdm5sZ2dtIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTc2OTk4NTUsImV4cCI6MjA3MzI3NTg1NX0.vFwVeZBRHW4FgA4jLlMUbgkcJO0VMUkVkUI6qtOIPvU'
  );

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppPaths.splash,
      routes: AppPaths.paths,
    );
  }
}


