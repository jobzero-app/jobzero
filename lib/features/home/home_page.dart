import 'package:flutter/material.dart';

import '../../shared/widgets/custom_location_filter_bar.dart';
import '../../shared/widgets/custom_category_filter_bar.dart';

/// The primary home view of the application.
/// Displays global filters and a scrollable feed of job and item cards.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Returns scrollable content directly without a Scaffold, 
    // as it is integrated within the MainScreen wrapper.
    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: 15, left: 16, right: 16, bottom: 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top filter section containing location and category selectors
          const Row(
            children: [
              CustomLocationFilterBar(),
              SizedBox(width: 10),
              CustomCategoryFilterBar(),
            ],
          ),
          
          const SizedBox(height: 25),
          
          // TODO: Implement and render the list of Job Cards
          const Center(
            child: Text(
              'Display the Job Cards', 
              style: TextStyle(color: Colors.white54)
            ),
          )
        ],
      ),
    );
  }
}