import 'package:flutter/material.dart';

/// A custom app bar widget for the JobZero application.
/// It provides global navigation access, branding, and primary action buttons.
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF121212), // Primary brand color (WhatsApp Green)
      elevation: 0,
      // 1. Hamburger menu icon
      leading: IconButton(
        icon: const Icon(Icons.menu, size: 30, color: Color(0xFF25D366)),
        onPressed: () {
          // Opens the side drawer
          Scaffold.of(context).openDrawer();
        },
      ),
      // 2. App Title
      title: const Text(
        'JobZero',
        style: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          letterSpacing: -0.5,
        ),
      ),
      actions: [
        // 3. Post (+) icon to show creation options
        IconButton(
          icon: const Icon(Icons.add_box_outlined, size: 26, color: Color(0xFF25D366)),
          onPressed: () {
            _showPostOptions(context);
          },
        ),
        
        // 4. Search icon to navigate to the search page
        IconButton(
          icon: const Icon(Icons.search, size: 26, color: Color(0xFF25D366)),
          onPressed: () {
            // TODO: Implement navigation to the search screen
            print("Search clicked");
          },
        ),

        // 5. Message icon
        Stack(
          alignment: Alignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.chat_rounded, size: 24, color: Color(0xFF25D366)),
              onPressed: () {
                // TODO: Implement navigation to the message page
                print("Message page clicked");
              },
            ),
            Positioned(
              right: 6,
              top: 8,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 211, 33, 33), // White badge background to match the green theme
                  shape: BoxShape.circle,
                ),
                child: const Text(
                  '8',
                  style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            )
          ],
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  // Displays a bottom sheet modal with 4 post creation options when the (+) button is pressed
  void _showPostOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E1E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Create Post / Add Item',
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 15),
                const Divider(color: Colors.white24),
                
                // List tiles for the 4 categories
                _buildPostOptionItem(context, 'Online Job (Fiverr style)', Icons.computer),
                _buildPostOptionItem(context, 'Part Time Job', Icons.access_time),
                _buildPostOptionItem(context, 'Full Time Job', Icons.work),
                _buildPostOptionItem(context, 'Item (Ikman style)', Icons.category),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPostOptionItem(BuildContext context, String title, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF25D366)),
      title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 15)),
      onTap: () {
        Navigator.pop(context);
        // TODO: Implement navigation to the respective post page
      },
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}