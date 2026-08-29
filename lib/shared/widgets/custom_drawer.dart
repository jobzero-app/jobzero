import 'package:flutter/material.dart';

/// A custom navigation drawer widget providing access to user profile, settings, and app-wide actions.
class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      // Dark background theme for the drawer surface
      backgroundColor: const Color(0xFF1E1E1E), 
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Header section displaying user profile details
          const UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              // Brand color matching the primary application theme
              color: Color(0xFF25D366), 
            ),
            accountName: Text(
              'Pasindu Vidushan', 
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)
            ),
            accountEmail: Text(
              'pasindu@example.com', 
              style: TextStyle(color: Colors.white70)
            ),
            currentAccountPicture: CircleAvatar(
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=11'),
            ),
          ),
          
          // Primary navigation menu items
          _buildDrawerItem(Icons.person_outline, 'My Profile', () {}),
          _buildDrawerItem(Icons.bookmark_border, 'Saved Jobs', () {}),
          _buildDrawerItem(Icons.settings_outlined, 'Settings', () {}),
          _buildDrawerItem(Icons.article_outlined, 'Terms & Conditions', () {}),
          
          const Divider(color: Colors.white24, thickness: 1, height: 30),
          
          // Destructive action (Logout) styled with distinct accent colors
          _buildDrawerItem(
            Icons.logout, 
            'Log Out', 
            () {}, 
            iconColor: Colors.redAccent, 
            textColor: Colors.redAccent
          ),
        ],
      ),
    );
  }

  /// A reusable helper method to construct standardized drawer list items.
  Widget _buildDrawerItem(
    IconData icon, 
    String title, 
    VoidCallback onTap, {
    Color iconColor = Colors.white70, 
    Color textColor = Colors.white
  }) {
    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(title, style: TextStyle(color: textColor, fontSize: 16)),
      onTap: onTap,
    );
  }
}