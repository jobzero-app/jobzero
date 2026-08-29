import 'package:flutter/material.dart';
import '../../main.dart'; 

/// The primary authentication screen for the JobZero application.
/// Implements a responsive, scrollable layout that guarantees full-screen
/// height distribution regardless of the device's screen size.
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        // LayoutBuilder dynamically provides the viewport constraints
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  // Ensures the scrollable area is at least as tall as the viewport
                  minHeight: constraints.maxHeight, 
                ),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Spacer(flex: 1), // Top proportional spacing
                        
                        // Brand Logo with a customized glowing shadow effect
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: const DecorationImage(
                              image: AssetImage('assets/Final_logo.png'),
                              fit: BoxFit.cover,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF25D366).withOpacity(0.2),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 30),
                        
                        // Welcome Header text
                        const Text(
                          'Welcome Back',
                          style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Sign in to continue your journey',
                          style: TextStyle(color: Colors.white54, fontSize: 14),
                        ),
                        const SizedBox(height: 40),

                        // Authentication Form Card
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E1E1E),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.white.withOpacity(0.05)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              _buildTextField(Icons.email_outlined, 'Email Address', 'Enter your email'),
                              const SizedBox(height: 20),
                              _buildTextField(Icons.lock_outline, 'Password', 'Enter your password', isPassword: true),
                              
                              const SizedBox(height: 12),
                              TextButton(
                                onPressed: () {
                                  // TODO: Implement forgot password flow
                                },
                                child: const Text('Forgot Password?', style: TextStyle(color: Color(0xFF25D366), fontSize: 12)),
                              ),
                              const SizedBox(height: 20),
                              
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF25D366),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  ),
                                  onPressed: () {
                                    // Navigates to the main application interface upon successful login
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(builder: (context) => const MainScreen()),
                                    );
                                  },
                                  child: const Text('Sign In', style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        const Spacer(flex: 2), // Flexible spacer pushing footer to the bottom
                        
                        // Alternative Social Login Section
                        const Row(
                          children: [
                            Expanded(child: Divider(color: Colors.white24)),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              child: Text('or continue with', style: TextStyle(color: Colors.white54, fontSize: 12)),
                            ),
                            Expanded(child: Divider(color: Colors.white24)),
                          ],
                        ),
                        const SizedBox(height: 25),
                        
                        // Google OAuth Provider Button
                        GestureDetector(
                          onTap: () {
                            // TODO: Implement Google OAuth authentication
                          },
                          child: Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E1E1E),
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(color: Colors.white.withOpacity(0.1)),
                            ),
                            child: const Center(
                              child: Text('G', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 30),
                        
                        // Footer Registration Link
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Don't have an account? ", style: TextStyle(color: Colors.white54)),
                            GestureDetector(
                              onTap: () {
                                // TODO: Navigate to registration screen
                              },
                              child: const Text('Sign Up', style: TextStyle(color: Color(0xFF25D366), fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  /// Helper method to construct styled text form fields for the authentication card.
  Widget _buildTextField(IconData icon, String label, String hint, {bool isPassword = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        const SizedBox(height: 8),
        TextField(
          obscureText: isPassword,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: Colors.white54, size: 20),
            suffixIcon: isPassword ? const Icon(Icons.visibility_off, color: Colors.white54, size: 20) : null,
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.white24, fontSize: 13),
            filled: true,
            fillColor: const Color(0xFF121212),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
          ),
        ),
      ],
    );
  }
}