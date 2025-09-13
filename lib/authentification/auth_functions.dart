import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;

Future<void> signUp(String email, String password) async {
  final response = await supabase.auth.signUp(
    email: email,
    password: password,
  );

  if (response.user != null) {
    print("Account has been created successfully");
  } else {
    print("Error : ${response}");
  }
}

Future<bool> signIn(String email, String password) async {
  try {
    final response = await supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );

    if (response.user != null) {
      print("Connected! ");
      return true;
    } else {
      return false;
    }
  } catch (e) {
    print("Error: $e");
    return false;
  }
}