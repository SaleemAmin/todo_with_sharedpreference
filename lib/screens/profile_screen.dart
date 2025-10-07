import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final bool isDark;
  final Function(bool) onThemeToggle;

  const ProfileScreen({
    super.key,
    required this.isDark,
    required this.onThemeToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Column(
            children: [
              //  Profile Card
              Card(
                elevation: 6,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding: const EdgeInsets.all(25),
                  child: Column(
                    children: [
                      //  Profile Image
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 8,
                              offset: const Offset(3, 4),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: 55,
                          backgroundColor: Colors.transparent,
                          child: ClipOval(
                            child: Image.asset(
                              'assets/logo.jpg',
                              fit: BoxFit.cover,
                              height: 110,
                              width: 110,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      const Text(
                        "Saleem",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        "saleemsoamin@example.com",
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),

                      const SizedBox(height: 25),
                      const Divider(thickness: 1),

                      ListTile(
                        leading: const Icon(Icons.person_outline, color: Colors.indigo),
                        title: const Text("About Me"),
                        subtitle: const Text(
                          "Flutter Internship Candidate\nPassionate about UI/UX and Dart.",
                          style: TextStyle(height: 1.4),
                        ),
                      ),

                      const Divider(thickness: 1),

                      //  Dark Mode Toggle
                      SwitchListTile(
                        title: const Text(
                          'Dark Mode',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                        ),
                        value: isDark,
                        onChanged: (value) {
                          onThemeToggle(value);

                          if (value == true) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Dark Mode Enabled'),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Light Mode Enabled'),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          }
                        },
                        secondary: const Icon(Icons.brightness_6, color: Colors.indigo),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),

              //  Logout Button
              ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Logged out successfully ')),
                  );
                  Navigator.pop(context); // Goes back to login screen
                },
                icon: const Icon(Icons.logout, color: Colors.white),
                label: const Text(
                  "Logout",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

