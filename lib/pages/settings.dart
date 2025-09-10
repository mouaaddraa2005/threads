import 'package:flutter/material.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
            "Settings",
            style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        children: [
          _buildSettingItem(
            icon: Icons.person_add_outlined,
            title: 'Follow and invite friends',
            onTap: () {},
          ),
          _buildSettingItem(
            icon: Icons.notifications_outlined,
            title: 'Notifications',
            onTap: () {},
          ),
          _buildSettingItem(
            icon: Icons.bookmark_outline,
            title: 'Saved',
            onTap: () {},
          ),
          _buildSettingItem(
            icon: Icons.favorite_outline,
            title: 'Liked',
            onTap: () {},
          ),
          _buildSettingItem(
            icon: Icons.access_time_outlined,
            title: 'Archive',
            onTap: () {},
          ),
          _buildSettingItem(
            icon: Icons.lock_outline,
            title: 'Privacy',
            onTap: () {},
          ),
          _buildSettingItem(
            icon: Icons.tune_outlined,
            title: 'Content preferences',
            onTap: () {},
          ),
          _buildSettingItem(
            icon: Icons.account_circle_outlined,
            title: 'Account',
            onTap: () {},
          ),
          _buildSettingItem(
            icon: Icons.person_outline,
            title: 'Account Status',
            onTap: () {},
          ),
          _buildSettingItem(
            icon: Icons.help_outline,
            title: 'Help',
            onTap: () {},
          ),
          _buildSettingItem(
            icon: Icons.info_outline,
            title: 'About',
            onTap: () {},
          ),
          const SizedBox(height: 5),
          _buildActionButton(
            title: 'Switch profiles',
            color: Colors.blue,
            onTap: () {},
          ),
          _buildActionButton(
            title: 'Log out',
            color: Colors.red,
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            Icon(
              icon,
              color: Colors.white,
              size: 24,
            ),
            const SizedBox(width: 16),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
            const Spacer(),
            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.grey,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Text(
          title,
          style: TextStyle(
            color: color,
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}