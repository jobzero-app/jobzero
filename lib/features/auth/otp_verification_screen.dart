import 'package:flutter/material.dart';
import '../../services/auth_api_service.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String email;
  final Map<String, dynamic> userData;

  const OtpVerificationScreen({
    super.key,
    required this.email,
    required this.userData,
  });

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final TextEditingController _otpController = TextEditingController();
  bool _isVerifying = false;
  int _attempts = 0;

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  void _showSnackBar(String message, Color color) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message, style: const TextStyle(color: Colors.white)), backgroundColor: color)
    );
  }

  Future<void> _verifyAndSignup() async {
    if (_otpController.text.length != 6) return;

    setState(() => _isVerifying = true);

    try {
      // මෙහිදී response යනු SignupResponse Object එකකි
      final response = await AuthApiService.signupUser(widget.userData, _otpController.text.trim());
      
      if (!mounted) return;
      setState(() => _isVerifying = false);

      // Handle different response scenarios
      if (response.isSuccess) {
        _showSnackBar('Account registered successfully! Please login.', Colors.green);
        Navigator.of(context).popUntil((route) => route.isFirst);
      } else if (response.attemptsExceeded) {
        _showSnackBar(response.message, Colors.red);
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) Navigator.of(context).popUntil((route) => route.isFirst);
        });
      } else if (response.isInvalidOtp) {
        setState(() => _attempts++);
        if (_attempts >= 3) {
          _showSnackBar('Too many failed attempts. Redirecting to Login...', Colors.red);
          Future.delayed(const Duration(seconds: 2), () {
            if (mounted) Navigator.of(context).popUntil((route) => route.isFirst);
          });
        } else {
          _showSnackBar('${response.message} ${3 - _attempts} attempts left.', Colors.redAccent);
        }
      } else {
        // Show general failure message
        _showSnackBar(response.message, Colors.redAccent);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _isVerifying = false);
      _showSnackBar('Network Error! Please try again.', Colors.red);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Email Verification', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text('We have sent a 6-digit OTP to ${widget.email}.', style: const TextStyle(color: Colors.white70, fontSize: 14)),
            const SizedBox(height: 30),
            
            TextField(
              controller: _otpController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white, fontSize: 24, letterSpacing: 10),
              textAlign: TextAlign.center,
              maxLength: 6,
              decoration: InputDecoration(
                hintText: '------',
                hintStyle: const TextStyle(color: Colors.white24, letterSpacing: 10),
                filled: true,
                fillColor: const Color(0xFF1E1E1E),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                counterText: "",
              ),
            ),
            
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF25D366),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: _isVerifying || _attempts >= 3 ? null : _verifyAndSignup,
                child: _isVerifying
                    ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.black, strokeWidth: 2))
                    : const Text('Verify', style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}