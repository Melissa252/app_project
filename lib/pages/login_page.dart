import 'package:flutter/material.dart';
import 'package:app_project/widgets/social_button.dart';
import 'package:app_project/authentification/auth_functions.dart';
import 'package:app_project/widgets/snackbarWidgets.dart';
import 'package:app_project/widgets/passwordWidget.dart';
import 'package:app_project/navigation/app_paths.dart';

class LogInPage extends StatefulWidget {
  const LogInPage({super.key});

  @override
  State<LogInPage> createState() => _LogInPageState();
}

class _LogInPageState extends State<LogInPage> {
  
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;

  Future<void> _handleLogin() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      showErrorSnackBar(context, "Please fill all fields");
      return;
    }

    setState(() {
      isLoading = true;
    });

    final success = await signIn(email, password);

    setState(() {
      isLoading = false;
    });

    if (success == true) {

      Navigator.pushReplacementNamed(context, '/home');
    } else {

      showErrorSnackBar(context, "Incorrect informations");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Padding(
          padding: EdgeInsets.only(left: 20.0),
          child: Icon(Icons.arrow_back),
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
                  'Welcome Back👋',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Sign to your account',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 18,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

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

            const Text(
              'Forgot Password?',
              style: TextStyle(
                fontFamily: 'Roboto',
                fontWeight: FontWeight.w600,
                color: Color(0xFF54408C),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: isLoading ? null : _handleLogin,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF54408C),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 144),
              ),
              child: isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text(
                      'Login',
                      style: TextStyle(
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Don't have an account?",
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
                SizedBox(width: 4),
                GestureDetector(
                onTap: () {
                Navigator.pushNamed(context, AppPaths.signUp); 
               },
              child: Text(
               "Sign Up",
              style: TextStyle(
              color: Color(0xFF54408C),
             fontWeight: FontWeight.w500,
             fontSize: 16,
            ),
          ),
        ),
              ],
            ),

            const SizedBox(height: 28),

            Row(
              children: const [
                Expanded(
                  child: Divider(
                    color: Color.fromARGB(255, 190, 190, 190),
                    thickness: 1,
                    endIndent: 10,
                  ),
                ),
                Text(
                  "Or with",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Expanded(
                  child: Divider(
                    color: Color.fromARGB(255, 190, 190, 190),
                    thickness: 1,
                    indent: 10,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            SocialButton(
              text: "Sign in with Google",
              imagePath: "assets/images/google_logo.png",
              onPressed: () {},
            ),

            const SizedBox(height: 8),

            SocialButton(
              text: "Sign in with Apple",
              imagePath: "assets/images/apple_logo.png",
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}