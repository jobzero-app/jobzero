import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

// Shared UI components
import 'shared/widgets/custom_app_bar.dart';
import 'shared/widgets/custom_drawer.dart';
import 'shared/widgets/glass_bottom_nav_bar.dart';

// Feature modules
import 'features/auth/login_page.dart';
import 'features/home/home_page.dart';
import 'features/chat_and_call/calls/call_page.dart';
import 'features/jobs/job_page.dart';
import 'features/items/item_page.dart';
import 'features/orders/order_page.dart';
import 'features/profile/profile_page.dart';

/// The entry point of the JobZero application.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");

  runApp(const JobZeroApp());
}

/// The root widget of the JobZero application.
/// Handles global theme configuration and initial routing.
class JobZeroApp extends StatelessWidget {
  const JobZeroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JobZero',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
      ),
      home: const LoginPage(),
    );
  }
}

/// The primary layout scaffold managing bottom navigation and top-level feature screens.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  /// Tracks the currently active index for the bottom navigation bar.
  int _currentIndex = 0;

  /// An indexed list of top-level feature screens corresponding to the navigation bar.
  final List<Widget> _pages = const [
    HomePage(),
    CallPage(),
    JobPage(),
    ItemPage(),
    OrderPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Extends the body behind the bottom navigation bar to support the glassmorphism blur effect.
      extendBody: true, 
      
      // Conditionally render the app bar and drawer exclusively on the Home screen (index 0).
      appBar: _currentIndex == 0 ? const CustomAppBar() : null,
      drawer: _currentIndex == 0 ? const CustomDrawer() : null,

      // Render the active feature screen based on the current navigation index.
      body: _pages[_currentIndex],

      // Custom frosted-glass bottom navigation bar.
      bottomNavigationBar: GlassBottomNavBar(
        currentIndex: _currentIndex,
        profileImageUrl: 'https://i.pravatar.cc/150?img=11', 
        onTap: (index) {
          // Update the navigation state and trigger a UI rebuild.
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}