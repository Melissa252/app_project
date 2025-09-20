import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MyAccountPage extends StatefulWidget {
  const MyAccountPage({super.key});

  @override
  State<MyAccountPage> createState() => _MyAccountPageState();
}

class _MyAccountPageState extends State<MyAccountPage> {
  final SupabaseClient supabase = Supabase.instance.client;

  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController passwordController;

  @override
  void initState() {
    super.initState();

    final user = supabase.auth.currentUser;

    nameController = TextEditingController(text: user?.userMetadata?['display_name'] ?? "Melissa");
    emailController = TextEditingController(text: user?.email ?? "");
    phoneController = TextEditingController(text: user?.userMetadata?['phone'] ?? "(+1) 234 567 890");
    passwordController = TextEditingController();
  }

  Future<void> updateProfile() async {
    final user = supabase.auth.currentUser;
    if (user == null) return;

    try {
      await supabase.auth.updateUser(
        UserAttributes(
          data: {
            'display_name': nameController.text,
            'phone': phoneController.text,
          },
          email: emailController.text,
          password: passwordController.text.isNotEmpty ? passwordController.text : null,
        ),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Profile updated successfully")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Account',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Center(
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 44,
                    backgroundColor: Colors.black,
                    child: Icon(Icons.person, color: Colors.white, size: 45),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Change Picture',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF54408C),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            const Text("Name", style: TextStyle(fontWeight: FontWeight.w500)),
            TextField(
              controller: nameController,
              decoration: _inputDecoration(),
            ),

            const SizedBox(height: 16),
            const Text("Email", style: TextStyle(fontWeight: FontWeight.w500)),
            TextField(
              controller: emailController,
              decoration: _inputDecoration(),
            ),

            const SizedBox(height: 16),
            const Text("Phone Number", style: TextStyle(fontWeight: FontWeight.w500)),
            TextField(
              controller: phoneController,
              decoration: _inputDecoration(),
            ),

            const SizedBox(height: 16),
            const Text("Password", style: TextStyle(fontWeight: FontWeight.w500)),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: _inputDecoration(),
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: updateProfile,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF54408C),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text(
                'Save Changes',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
            )
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration() {
    return InputDecoration(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide.none,
      ),
      filled: true,
      fillColor: const Color.fromARGB(179, 243, 243, 243),
    );
  }
}
