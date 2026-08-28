import 'package:flutter/material.dart';
import 'dart:ui';

/// A custom bottom navigation bar featuring a glassmorphism (frosted glass) effect.
class GlassBottomNavBar extends StatelessWidget {
  /// The currently selected index of the navigation bar.
  final int currentIndex;

  /// Callback triggered when a navigation item is tapped.
  final ValueChanged<int> onTap;

  /// Optional URL for the user's profile image. If null, a fallback icon is displayed.
  final String? profileImageUrl;

  const GlassBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.profileImageUrl,
  });

  /// Builds the foundational structure for a navigation item, handling
  /// tap events, selection state styling, and internal layout.
  Widget _buildBaseItem({required int index, required String label, required Widget child}) {
    final isSelected = currentIndex == index;
    
    return GestureDetector(
      onTap: () => onTap(index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: isSelected
            ? BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
              )
            : const BoxDecoration(color: Colors.transparent),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            child,
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.white54,
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Helper method to construct standard icon-based navigation items.
  Widget _buildNavItem(IconData icon, String label, int index) {
    return _buildBaseItem(
      index: index,
      label: label,
      child: Icon(
        icon, 
        color: currentIndex == index ? Colors.white : Colors.white54, 
        size: 26,
      ),
    );
  }

  /// Helper method specifically for building the profile navigation item.
  /// It renders a network image if available, otherwise defaults to a generic person icon.
  Widget _buildProfileItem(String label, int index) {
    final isSelected = currentIndex == index;
    
    return _buildBaseItem(
      index: index,
      label: label,
      child: Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? Colors.white : Colors.transparent, 
            width: 1.5,
          ),
          image: profileImageUrl != null
              ? DecorationImage(
                  image: NetworkImage(profileImageUrl!), 
                  fit: BoxFit.cover,
                )
              : null,
        ),
        child: profileImageUrl == null
            ? Icon(
                Icons.person, 
                size: 20, 
                color: isSelected ? Colors.white : Colors.white54,
              )
            : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, bottom: 15),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(35),
          child: BackdropFilter(
            // Applies a high-sigma blur for the underlying frosted glass effect
            filter: ImageFilter.blur(sigmaX: 25, sigmaY: 25),
            child: Container(
              decoration: BoxDecoration(
                // Linear gradient to enhance the glassmorphism surface reflection
                gradient: LinearGradient(
                  colors: [
                    Colors.white.withOpacity(0.1),
                    Colors.white.withOpacity(0.05),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(35),
                border: Border.all(
                  color: Colors.white.withOpacity(0.2), 
                  width: 1,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildNavItem(Icons.home_filled, 'Home', 0),
                    _buildNavItem(Icons.call_outlined, 'Call', 1),
                    _buildNavItem(Icons.work_outline, 'Job', 2),
                    _buildNavItem(Icons.category_outlined, 'Item', 3),
                    _buildNavItem(Icons.receipt_long_outlined, 'Order', 4),
                    _buildProfileItem('Profile', 5),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}