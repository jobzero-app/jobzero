import 'package:flutter/material.dart';
import '../../services/auth_api_service.dart';
import '../../shared/widgets/custom_inputs.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  
  // Controllers
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nicController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  bool _isOtpSent = false;
  bool _isLoading = false;
  bool _isPasswordHidden = true;
  bool _isConfirmHidden = true;

  Future<void> _handleSendOtp() async {
    String email = _emailController.text.trim();
    String nic = _nicController.text.trim();

    // Manual Validation: Checking if a field is empty
    if (email.isEmpty || nic.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter both Email and NIC'), backgroundColor: Colors.orange)
      );
      return;
    }

    setState(() => _isLoading = true);
    
    // Sending data to the backend API
    String result = await AuthApiService.sendForgotPasswordOtp(email, nic);

    setState(() => _isLoading = false);

    if (result == "success") {
      setState(() => _isOtpSent = true); // If successful, move to the next step
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('OTP sent to your email!'), backgroundColor: Colors.green)
      );
    } else {
      // Display the error message if the data in the database is missing or incorrect.
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.error_outline, color: Colors.white),
              const SizedBox(width: 10),
              Expanded(child: Text(result, style: const TextStyle(color: Colors.white))),
            ],
          ), 
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        )
      );
    }
  }

  Future<void> _handleResetPassword() async {
    String otp = _otpController.text.trim();
    String newPassword = _passwordController.text;
    String confirmPassword = _confirmPasswordController.text;

    // Manual Validation: OTP and Password Verification
    if (otp.length != 6 || newPassword.isEmpty || confirmPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields correctly'), backgroundColor: Colors.orange)
      );
      return;
    }

    if (newPassword != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Passwords do not match!'), backgroundColor: Colors.redAccent)
      );
      return;
    }

    setState(() => _isLoading = true);

    String result = await AuthApiService.resetPassword(
      _emailController.text.trim(),
      otp,
      newPassword,
    );

    setState(() => _isLoading = false);

    if (result == "success") {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password Reset Successful! Please login.'), backgroundColor: Colors.green)
      );
      Navigator.pop(context); // Returns to the Login page
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result), backgroundColor: Colors.redAccent)
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Reset Password', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(
                  _isOtpSent ? 'Enter the 6-digit OTP and your new password.' : 'Verify your identity to reset your password.',
                  style: const TextStyle(color: Colors.white54, fontSize: 14),
                ),
                const SizedBox(height: 40),

                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E1E1E),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withOpacity(0.05)),
                  ),
                  child: AnimatedCrossFade(
                    duration: const Duration(milliseconds: 400),
                    crossFadeState: _isOtpSent ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                    
                    // Step One: Email and NIC
                    firstChild: Column(
                      children: [
                        CustomTextField(
                          icon: Icons.email_outlined,
                          label: 'Email Address',
                          hint: 'Enter your registered email',
                          controller: _emailController,
                          isEmail: true,
                        ),
                        const SizedBox(height: 20),
                        CustomTextField(
                          icon: Icons.badge_outlined,
                          label: 'NIC Number',
                          hint: 'Enter your NIC',
                          controller: _nicController,
                        ),
                        const SizedBox(height: 30),
                        SizedBox(
                          width: double.infinity, height: 50,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF25D366), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                            onPressed: _isLoading ? null : _handleSendOtp,
                            child: _isLoading ? const CircularProgressIndicator(color: Colors.black) : const Text('Send OTP', style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ],
                    ),

                    // Second step: OTP and new password
                    secondChild: Column(
                      children: [
                        CustomTextField(
                          icon: Icons.message_outlined,
                          label: '6-Digit OTP',
                          hint: 'Enter OTP',
                          controller: _otpController,
                        ),
                        const SizedBox(height: 20),
                        CustomTextField(
                          icon: Icons.lock_outline,
                          label: 'New Password',
                          hint: 'Enter new password',
                          controller: _passwordController,
                          isPassword: true,
                          isObscured: _isPasswordHidden,
                          onVisibilityToggle: () => setState(() => _isPasswordHidden = !_isPasswordHidden),
                        ),
                        const SizedBox(height: 20),
                        CustomTextField(
                          icon: Icons.lock_reset_outlined,
                          label: 'Confirm New Password',
                          hint: 'Confirm new password',
                          controller: _confirmPasswordController,
                          isPassword: true,
                          isObscured: _isConfirmHidden,
                          onVisibilityToggle: () => setState(() => _isConfirmHidden = !_isConfirmHidden),
                        ),
                        const SizedBox(height: 30),
                        SizedBox(
                          width: double.infinity, height: 50,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF25D366), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                            onPressed: _isLoading ? null : _handleResetPassword,
                            child: _isLoading ? const CircularProgressIndicator(color: Colors.black) : const Text('Reset Password', style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}