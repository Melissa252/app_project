import 'package:app_project/pages/account_page.dart';
import 'package:app_project/pages/address.dart';
import 'package:app_project/pages/help_page.dart';
import 'package:app_project/pages/wishlist_page.dart';
import 'package:flutter/material.dart';
import 'package:app_project/navigation/navigation_bar.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:app_project/pages/login_page.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  
  Future<void> _logout(BuildContext context) async {
    final supabase = Supabase.instance.client;

    await supabase.auth.signOut();


    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LogInPage()),
      (route) => false,
    );
  }

  
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Confirm Logout"),
        content: const Text("Are you sure you want to log out?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.of(ctx).pop();
              await _logout(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF54408C),
              foregroundColor: Colors.white,
            ),
            child: const Text("Logout"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;

    final displayName = user?.userMetadata?['display_name'] ?? "Melissa";
    final email = user?.email ?? "No Email";
    final phone = user?.phone ?? "No Phone";

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Profile",
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          const SizedBox(height: 16),

          
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(
                bottom: BorderSide(color: Colors.grey, width: 0.2),
              ),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius:22,
                  backgroundColor: Colors.black,
                  child: Icon(Icons.person, color: Colors.white,size: 22,),
                ),
                const SizedBox(width: 16),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        displayName,
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 18),
                      ),
                     // const SizedBox(height: 4),
                      Text(
                        phone,
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        email,
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                    ],
                  ),
                ),

                TextButton(
                  onPressed: () => _showLogoutDialog(context),
                  child: const Text(
                    "Logout",
                    style: TextStyle(color: Colors.red, fontSize: 16),
                  ),
                )
              ],
            ),
          ),

          const SizedBox(height: 20),

          
          Expanded(
            child: ListView(
              children: [
                ProfileMenuItem(
                  icon: Icons.person,
                  text: "My Account",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const MyAccountPage()),
                    );
                  },
                ),
                ProfileMenuItem(
                  icon: Icons.location_on,
                  text: "Address",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const AddressPage()),
                    );
                  },
                ),
                ProfileMenuItem(
                  icon: Icons.favorite,
                  text: "Your Favorites",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const WishlistPage()),
                    );
                  },
                ),
                ProfileMenuItem(
                  icon: Icons.help_outline,
                  text: "Help Center",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const HelpPage()),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),

      bottomNavigationBar: const NavigationBarWidget(),
    );
  }
}

class ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;

  const ProfileMenuItem({
    super.key,
    required this.icon,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 20,
        backgroundColor: Colors.white,
        child: Icon(
          icon,
          color: Color(0xFF54408C),
        ),
      ),
      title: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      trailing:
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: onTap,
    );
  }
}
