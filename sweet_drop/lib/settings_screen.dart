import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'favorite_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDE7EF),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Center(
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 55,
                        backgroundImage: const NetworkImage(
                          "https://i.pinimg.com/236x/ee/94/15/ee941507574432c7c2b00e5bbae93e43.jpg",
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "My Profile",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFCE5A7A),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Settings",
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFCE5A7A),
                  ),
                ),

                const SizedBox(height: 25),

                // Notifications
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: SwitchListTile(
                    title: const Text(
                      "Notifications",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFCE5A7A)),
                    ),
                    subtitle: const Text(
                      "Enable or disable recipe alerts",
                      style: TextStyle(fontSize: 13),
                    ),
                    value: notificationsEnabled,
                    activeColor: Color(0xFFCE5A7A),
                    onChanged: (value) {
                      setState(() {
                        notificationsEnabled = value;
                      });
                    },
                  ),
                ),

                const SizedBox(height: 15),

                // Favorites
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.favorite,
                        size: 28, color: Color(0xFFCE5A7A)),
                    title: const Text(
                      "Favorites",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFCE5A7A),
                      ),
                    ),
                    subtitle: const Text(
                      "View saved recipes",
                      style: TextStyle(fontSize: 13),
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const FavoriteScreen()),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 15),

                // About
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const ListTile(
                    leading: Icon(Icons.info_outline,
                        color: Color(0xFFCE5A7A), size: 28),
                    title: Text(
                      "About App",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFCE5A7A),
                      ),
                    ),
                    subtitle: Text(
                      "SweetDrop — cute dessert recipes app.\nMade with Flutter 💗",
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Logout
                InkWell(
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const LoginScreen()),
                      (route) => false,
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 15),
                    decoration: BoxDecoration(
                      color: const Color(0xFFCE5A7A),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Center(
                      child: Text(
                        "Logout",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
