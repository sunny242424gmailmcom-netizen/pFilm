

import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Widget settingItem({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: const Color(0xFFD4AF37),
      ),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(
        Icons.chevron_right,
        color: Colors.white54,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Settings',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
              color: Color(0xFFD4AF37),
            ),
          ),

          const SizedBox(height: 20),

          const CircleAvatar(
            radius: 38,
            backgroundColor: Color(0xFF382B16),
            child: Icon(
              Icons.person,
              size: 42,
              color: Color(0xFFD4AF37),
            ),
          ),

          const SizedBox(height: 10),

          const Center(
            child: Text(
              'pFilm User',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 25),

          settingItem(
            icon: Icons.hd,
            title: 'Video Quality',
            subtitle: 'Default quality: 1080p',
          ),

          settingItem(
            icon: Icons.language,
            title: 'Language',
            subtitle: 'English / Hindi',
          ),

          settingItem(
            icon: Icons.download,
            title: 'Download Settings',
            subtitle: 'Manage saved videos',
          ),

          settingItem(
            icon: Icons.notifications_outlined,
            title: 'Notifications',
            subtitle: 'Manage notifications',
          ),

          settingItem(
            icon: Icons.lock_outline,
            title: 'Privacy & Security',
            subtitle: 'Protect your account',
          ),

          settingItem(
            icon: Icons.help_outline,
            title: 'Help & Support',
            subtitle: 'Get help with pFilm',
          ),

          const SizedBox(height: 25),

          SizedBox(
            height: 50,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFFD4AF37),
                side: const BorderSide(
                  color: Color(0xFFD4AF37),
                ),
              ),
              onPressed: () async {
                try {
                  await AuthService.signOut();

                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Signed out successfully'),
                      ),
                    );
                  }
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(e.toString())),
                    );
                  }
                }
              },
              icon: const Icon(Icons.logout),
              label: const Text('Sign Out'),
            ),
          ),

          const SizedBox(height: 20),

          const Center(
            child: Text(
              'pFilm Version 1.0.0',
              style: TextStyle(color: Colors.white54),
            ),
          ),
        ],
      ),
    );
  }
}
