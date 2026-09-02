import 'package:flutter/material.dart';
import '../../services/auth_api_service.dart';
import '../../shared/widgets/custom_inputs.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _nicController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  String? _selectedGender;
  final List<String> _genders = ['Male', 'Female', 'Other'];

  bool _isPasswordHidden = true;
  bool _isConfirmHidden = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _nicController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleSignup() async {
    if (_formKey.currentState!.validate()) {
      if (_selectedGender == null) {
        _showSnackBar('Please select your gender', Colors.red);
        return;
      }

      setState(() => _isLoading = true);
      String email = _emailController.text.trim();

      try {
        final response = await AuthApiService.sendOtp(email);
        if (mounted) setState(() => _isLoading = false);

        if (response.statusCode == 200) {
          _showOtpDialog(email);
        } else {
          _showSnackBar('Failed to send OTP: ${response.body}', Colors.red);
        }
      } catch (e) {
        if (mounted) setState(() => _isLoading = false);
        _showSnackBar('Connection Error: $e', Colors.redAccent);
      }
    }
  }

  void _showOtpDialog(String email) {
    int attempts = 0;
    TextEditingController otpController = TextEditingController();
    bool isVerifying = false;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: const Color(0xFF1E1E1E),
              title: const Text('Email Verification', style: TextStyle(color: Colors.white)),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('We have sent a 6-digit OTP to $email.', style: const TextStyle(color: Colors.white70, fontSize: 13)),
                  const SizedBox(height: 15),
                  TextField(
                    controller: otpController,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(color: Colors.white, fontSize: 18, letterSpacing: 5),
                    textAlign: TextAlign.center,
                    maxLength: 6,
                    decoration: InputDecoration(
                      hintText: '------',
                      hintStyle: const TextStyle(color: Colors.white24),
                      filled: true,
                      fillColor: const Color(0xFF121212),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                      counterText: "",
                    ),
                  ),
                  if (attempts > 0)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text('Invalid OTP. ${3 - attempts} attempts left.', style: const TextStyle(color: Colors.redAccent, fontSize: 12)),
                    )
                ],
              ),
              actions: [
                TextButton(
                  onPressed: isVerifying ? null : () => Navigator.pop(context),
                  child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF25D366)),
                  onPressed: isVerifying
                      ? null
                      : () async {
                          if (otpController.text.length != 6) return;
                          setDialogState(() => isVerifying = true);

                          final userData = {
                            "fullName": _nameController.text.trim(),
                            "email": email,
                            "mobile": _mobileController.text.trim(),
                            "nic": _nicController.text.trim(),
                            "gender": _selectedGender,
                            "password": _passwordController.text,
                          };

                          try {
                            final response = await AuthApiService.signupUser(userData, otpController.text.trim());
                            setDialogState(() => isVerifying = false);

                            if (response.statusCode == 200) {
                              Navigator.pop(context);
                              _showSnackBar('Account registered successfully!', Colors.green);
                              Navigator.pop(context); // Go to login
                            } else {
                              setDialogState(() => attempts++);
                              if (attempts >= 3) {
                                Navigator.pop(context);
                                _showSnackBar('Too many failed attempts. Redirecting...', Colors.red);
                                Navigator.pop(context); // Go to login
                              }
                            }
                          } catch (e) {
                            setDialogState(() => isVerifying = false);
                            _showSnackBar('Network Error!', Colors.red);
                          }
                        },
                  child: isVerifying
                      ? const SizedBox(width: 15, height: 15, child: CircularProgressIndicator(color: Colors.black, strokeWidth: 2))
                      : const Text('Verify', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message, style: const TextStyle(color: Colors.white)), backgroundColor: color));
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
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Create Account', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      const Text('Sign up to get started with JobZero', style: TextStyle(color: Colors.white54, fontSize: 14)),
                      const SizedBox(height: 20),
                      
                      CustomTextField(
                        icon: Icons.person_outline,
                        label: 'Full Name',
                        hint: 'Enter your full name',
                        controller: _nameController,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) return 'Full Name is required';
                          if (!RegExp(r'^[a-zA-Z\s]{2,50}$').hasMatch(value.trim())) return 'Only letters and spaces are allowed';
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      CustomTextField(
                        icon: Icons.email_outlined,
                        label: 'Email Address',
                        hint: 'e.g. name@gmail.com',
                        controller: _emailController,
                        isEmail: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Email is required';
                          if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) return 'Enter a valid email address';
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      CustomTextField(
                        icon: Icons.phone_outlined,
                        label: 'Mobile Number',
                        hint: 'Enter your mobile number',
                        controller: _mobileController,
                        isPhone: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Mobile Number is required';
                          if (value.length < 10) return 'Enter a valid 10-digit number';
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      CustomTextField(
                        icon: Icons.badge_outlined,
                        label: 'NIC Number',
                        hint: 'Enter your NIC',
                        controller: _nicController,
                        validator: (value) => value!.isEmpty ? 'NIC is required' : null,
                      ),
                      const SizedBox(height: 12),
                      CustomGenderDropdown(
                        selectedGender: _selectedGender,
                        genders: _genders,
                        onChanged: (newValue) => setState(() => _selectedGender = newValue),
                      ),
                      const SizedBox(height: 12),
                      CustomTextField(
                        icon: Icons.lock_outline,
                        label: 'Password',
                        hint: 'Create a password',
                        controller: _passwordController,
                        isPassword: true,
                        isObscured: _isPasswordHidden,
                        onVisibilityToggle: () => setState(() => _isPasswordHidden = !_isPasswordHidden),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Password is required';
                          if (value.length < 8) return 'Password must be at least 8 characters';
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      CustomTextField(
                        icon: Icons.lock_reset_outlined,
                        label: 'Confirm Password',
                        hint: 'Confirm your password',
                        controller: _confirmPasswordController,
                        isPassword: true,
                        isObscured: _isConfirmHidden,
                        onVisibilityToggle: () => setState(() => _isConfirmHidden = !_isConfirmHidden),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Please confirm your password';
                          if (value != _passwordController.text) return 'Passwords do not match';
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF25D366),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: _isLoading ? null : _handleSignup,
                  child: _isLoading
                      ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.black, strokeWidth: 2))
                      : const Text('Sign Up', style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}