import 'package:flutter/material.dart';
import 'package:app_project/authentification/auth_functions.dart';
import 'package:app_project/widgets/passwordWidget.dart';
import 'package:app_project/navigation/app_paths.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> handleRegister() async {
    await signUp(emailController.text, passwordController.text);


    if (mounted) {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 20.0),
          child: const Icon(Icons.arrow_back),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 24.0, right: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),


            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Sign Up',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  'Create account and choose favorite menu',
                  style: TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                      fontWeight: FontWeight.w400),
                ),
              ],
            ),

            const SizedBox(height: 24),

            const Text(
              'Name',
              style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w500),
            ),
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                hintText: "Your name",
                labelStyle: const TextStyle(color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: const Color.fromARGB(179, 243, 243, 243),
              ),
            ),

            const SizedBox(height: 16),


            const Text(
              'Email',
              style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w500),
            ),
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                hintText: "Your email",
                labelStyle: const TextStyle(color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: const Color.fromARGB(179, 243, 243, 243),
              ),
            ),

            const SizedBox(height: 16),


            const Text(
              'Password',
              style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w500),
            ),

            PasswordField(controller: passwordController),
            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: handleRegister,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF54408C),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 144),
              ),
              child: const Text(
                'Register',
                style: TextStyle(
                    fontFamily: 'Roboto',
                    fontWeight: FontWeight.w700,
                    fontSize: 14),
              ),
            ),

            const SizedBox(height: 20),

            // Lien vers Sign In
            Padding(
              padding: const EdgeInsets.only(left: 76.0),
              child: Row(
                children:  [
                  Text(
                    "Have an account?",
                    style: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                        fontSize: 16),
                  ),
                  SizedBox(width: 4),
                  GestureDetector(
                  onTap: () {
                  Navigator.pushNamed(context, AppPaths.login); //    navigation vers login
                  },
                  child: Text(
                   "Sign In",
                  style: TextStyle(
                  color: Color(0xFF54408C),
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
                ),
                ),
                ],
              ),
            ),

            const Spacer(),


            Padding(
              padding: const EdgeInsets.only(left: 52.0),
              child: Column(
                children: const [
                  Text(
                    "By clicking Register, you agree to our",
                    style: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                        fontSize: 14),
                  ),
                  Text(
                    "Terms, Data Policy.",
                    style: TextStyle(
                        color: Color(0xFF54408C),
                        fontWeight: FontWeight.w500,
                        fontSize: 15),
                  )
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}


