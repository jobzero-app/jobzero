import 'package:flutter/material.dart';

/// A custom filter bar widget that displays the currently selected category
/// and triggers a modal bottom sheet to choose a new category.
class CustomCategoryFilterBar extends StatefulWidget {
  const CustomCategoryFilterBar({super.key});

  @override
  State<CustomCategoryFilterBar> createState() => _CustomCategoryFilterBarState();
}

class _CustomCategoryFilterBarState extends State<CustomCategoryFilterBar> {
  // Stores the currently active selected category state.
  String _selectedCategory = 'Online Job';

  // Predefined list of available job and item categories.
  final List<String> _categories = [
    'All job & Item',
    'Online Job',
    'Part Time Job',
    'Full Time Job',
    'Item'
  ];

  /// Opens a modal bottom sheet presenting the list of categories for user selection.
  void _openCategorySelection() async {
    final result = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: const Color(0xFF1E1E1E), // Dark background theme for the sheet
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 15),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Constrains height to content size
              children: [
                const Padding(
                  padding: EdgeInsets.only(bottom: 10),
                  child: Text(
                    'Select Category',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                const Divider(color: Colors.white24),
                // Maps category items into interactive list tiles
                ..._categories.map((category) => ListTile(
                      title: Text(category, style: const TextStyle(color: Colors.white, fontSize: 15)),
                      // Displays a checkmark icon if the category is currently selected
                      trailing: _selectedCategory == category 
                          ?const Icon(Icons.check_circle, color: Color(0xFF25D366))
                          : null,
                      onTap: () => Navigator.pop(context, category),
                    )),
              ],
            ),
          ),
        );
      },
    );

    // Update state if a new category was selected and returned
    if (result != null) {
      setState(() {
        _selectedCategory = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: _openCategorySelection,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Row(
            children: [
              const Icon(Icons.category_outlined, color: Colors.white70, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _selectedCategory,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const Icon(Icons.keyboard_arrow_down, color: Colors.white70, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}