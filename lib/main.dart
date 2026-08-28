import 'package:flutter/material.dart';

// ඔබගේ ව්‍යාපෘතියේ නමට අනුව මේවායේ imports වෙනස් විය හැක (උදා: 'package:jobzero/...')
import 'shared/widgets/custom_app_bar.dart';
import 'shared/widgets/glass_bottom_nav_bar.dart';
import 'shared/widgets/custom_filter_bar.dart'; 

void main() {
  runApp(const JobZeroApp());
}

class JobZeroApp extends StatelessWidget {
  const JobZeroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JobZero',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF121212),
          elevation: 0,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      
      // 1. Reusable App Bar එක
      appBar: const CustomAppBar(),

      // 2. මැද කොටස (Body)
      body: const Padding(
        padding: EdgeInsets.only(top: 15, left: 16, right: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomFilterBar(), // දිස්ත්‍රික්ක සහ කාණ්ඩ Dropdown එක
            SizedBox(height: 25),
            // Job Cards ඉදිරියේදී මෙතැනට එකතු වේ
          ],
        ),
      ),

      // 3. Reusable Bottom Navigation Bar එක
      bottomNavigationBar: GlassBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}