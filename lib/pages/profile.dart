import 'package:app_project/pages/account_page.dart';
import 'package:app_project/pages/address.dart';
import 'package:app_project/pages/help_page.dart';
import 'package:app_project/pages/wishlist_page.dart';
import 'package:flutter/material.dart';
import 'package:app_project/navigation/navigation_bar.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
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
          SizedBox(height:16),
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
                  radius: 30,
                  backgroundImage: AssetImage("assets/images/vendor1.png"),
                ),
                const SizedBox(width: 16),

                
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("John Doe",
                          style: TextStyle(
                              fontWeight: FontWeight.w700, fontSize: 18)),
                      SizedBox(height: 4),
                      Text(
                        "(+1) 234 567 890",
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                    ],
                  ),
                ),

                TextButton(
                  onPressed: () {},
                  child: const Text(
                    "Logout",
                    style: TextStyle(color: Colors.red, fontSize: 16),
                  ),
                )
              ],
            ),
          ),

          SizedBox(height:20),
          Expanded(
            child: ListView(
              children:  [
                ProfileMenuItem(
                    icon: Icons.person, text: "My Account",
                    onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const MyAccountPage()),
                    );
                  },
                ),
                ProfileMenuItem(
                    icon: Icons.location_on, text: "Address",
                    onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AddressPage()),
                    );
                  },
                ),
                ProfileMenuItem(
                  icon: Icons.favorite,
                  text: "Your Favorites",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const WishlistPage()),
                    );
                  },
                ),
                ProfileMenuItem(
                    icon: Icons.help_outline, text: "Help Center",
                    onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const HelpPage()),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),

      bottomNavigationBar: NavigationBarWidget()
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
        child: Icon(icon, color: const Color(0xFF54408C),),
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

