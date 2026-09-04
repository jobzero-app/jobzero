import 'package:flutter/material.dart';
import '../../services/auth_api_service.dart';
import '../../shared/widgets/custom_inputs.dart';
import 'otp_verification_screen.dart';
import '../../utils/sri_lankan_nic_validator.dart';

class PersonalSignupForm extends StatefulWidget {
  const PersonalSignupForm({super.key});

  @override
  State<PersonalSignupForm> createState() => _PersonalSignupFormState();
}

class _PersonalSignupFormState extends State<PersonalSignupForm> {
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

  void _showSnackBar(String message, Color color) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message, style: const TextStyle(color: Colors.white)), backgroundColor: color)
    );
  }

  Future<void> _handleSignup() async {
    // Form Validation
    if (!_formKey.currentState!.validate()) return;
    
    if (_selectedGender == null) {
      _showSnackBar('Please select your gender', Colors.redAccent);
      return;
    }

    String email = _emailController.text.trim();
    String nic = _nicController.text.trim();

    setState(() => _isLoading = true);

    try {
      // Send OTP API Call
      final response = await AuthApiService.sendOtp(email, nic);
      
      if (!mounted) return;
      setState(() => _isLoading = false);

      if (response == "success") {
        // OTP sent successfully, navigate to OTP Verification Screen
        final userData = {
          "fullName": _nameController.text.trim(), 
          "email": email,
          "mobile": _mobileController.text.trim(),
          "nic": nic,
          "gender": _selectedGender,
          "password": _passwordController.text,
        };

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => OtpVerificationScreen(
              email: email,
              userData: userData,
            ),
          ),
        );
      } else {
        // Show error message from the API response
        _showSnackBar(response, Colors.redAccent);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      _showSnackBar('Network Error! Please try again.', Colors.redAccent);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Responsive Design: Adjust padding based on screen size
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 15.0),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  const Text(
                    'Create Account', 
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Sign up to get started with JobZero', 
                    style: TextStyle(color: Colors.white54, fontSize: 13)
                  ),
                  const SizedBox(height: 12),
                  CustomTextField(
                    icon: Icons.person_outline,
                    label: 'Full Name',
                    hint: 'Enter your full name',
                    controller: _nameController,
                    validator: (value) => value == null || value.trim().isEmpty ? 'Full Name is required' : null,
                  ),
                  const SizedBox(height: 10),
                  CustomTextField(
                    icon: Icons.email_outlined,
                    label: 'Email Address',
                    hint: 'e.g. name@gmail.com',
                    controller: _emailController,
                    isEmail: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Email is required';
                      if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value)) return 'Invalid email format';
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  CustomTextField(
                    icon: Icons.phone_outlined,
                    label: 'Mobile Number',
                    hint: 'Enter your mobile number',
                    controller: _mobileController,
                    isPhone: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Mobile Number is required';
                      if (!RegExp(r'^\d{10}$').hasMatch(value)) return 'Must be exactly 10 digits';
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  CustomTextField(
                    icon: Icons.badge_outlined,
                    label: 'NIC Number',
                    hint: 'Enter your NIC',
                    controller: _nicController,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) return 'NIC is required';
                      
                      // Validate NIC and Gender
                      final nicData = SriLankanNicValidator.validate(
                        value, 
                        expectedGender: _selectedGender
                      );

                      if (nicData == null) {
                         return 'Invalid NIC or Gender mismatch';
                      }
                      
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  CustomGenderDropdown(
                    selectedGender: _selectedGender,
                    genders: _genders,
                    onChanged: (newValue) => setState(() => _selectedGender = newValue),
                  ),
                  const SizedBox(height: 10),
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
                      if (!RegExp(r'^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[@#$%^&+=!]).{8,64}$').hasMatch(value)) {
                        return '8+ characters • A-Z • a-z • 0-9 • Symbol(! @ # %)';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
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
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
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
          ],
        ),
      ),
    );
  }
}