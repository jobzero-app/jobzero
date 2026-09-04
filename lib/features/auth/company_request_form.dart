import 'package:flutter/material.dart';
import '../../shared/widgets/custom_inputs.dart';
import '../../services/auth_api_service.dart';

class CompanyRequestForm extends StatefulWidget {
  const CompanyRequestForm({super.key});

  @override
  State<CompanyRequestForm> createState() => _CompanyRequestFormState();
}

class _CompanyRequestFormState extends State<CompanyRequestForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _companyNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _contactPersonController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _websiteController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _companyNameController.dispose();
    _emailController.dispose();
    _contactPersonController.dispose();
    _phoneController.dispose();
    _websiteController.dispose();
    super.dispose();
  }

  void _showSnackBar(String message, Color color) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message, style: const TextStyle(color: Colors.white)), backgroundColor: color)
    );
  }

  void _handleRequestAccount() async {
    if (!_formKey.currentState!.validate()) return;
    
    String email = _emailController.text.trim();
    String phone = _phoneController.text.trim();

    // Strict Frontend Validation
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      _showSnackBar('Please enter a valid email address', Colors.redAccent);
      return;
    }
    if (!RegExp(r'^\d{10}$').hasMatch(phone)) {
      _showSnackBar('Contact number must be exactly 10 digits', Colors.redAccent);
      return;
    }

    setState(() => _isLoading = true);
    
    final requestData = {
      "companyName": _companyNameController.text.trim(),
      "officialEmail": email,
      "contactPerson": _contactPersonController.text.trim(),
      "contactNumber": phone,
      "website": _websiteController.text.trim(),
    };

    String result = await AuthApiService.submitCompanyRequest(requestData);
    
    if (!mounted) return;
    setState(() => _isLoading = false);

    if (result == "success") {
      _showSnackBar('Request Sent! Our team will contact you shortly.', Colors.green);
      Navigator.pop(context);
    } else {
      _showSnackBar(result, Colors.redAccent);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 15.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Company Account', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  const Text('Submit your details. Our team will verify your request and give you a call to set up your account.', style: TextStyle(color: Colors.white54, fontSize: 13)),
                  const SizedBox(height: 15),
                  
                  CustomTextField(
                    icon: Icons.business_outlined,
                    label: 'Company Name',
                    hint: 'Enter registered company name',
                    controller: _companyNameController,
                    validator: (value) => value!.isEmpty ? 'Company Name is required' : null,
                  ),
                  const SizedBox(height: 10),
                  CustomTextField(
                    icon: Icons.email_outlined,
                    label: 'Official Email',
                    hint: 'e.g. hr@company.com',
                    controller: _emailController,
                    isEmail: true,
                    validator: (value) => value!.isEmpty ? 'Official Email is required' : null,
                  ),
                  const SizedBox(height: 10),
                  CustomTextField(
                    icon: Icons.person_outline,
                    label: 'Contact Person Name',
                    hint: 'Name of the HR / Manager',
                    controller: _contactPersonController,
                    validator: (value) => value!.isEmpty ? 'Contact Person is required' : null,
                  ),
                  const SizedBox(height: 10),
                  CustomTextField(
                    icon: Icons.phone_outlined,
                    label: 'Contact Number',
                    hint: 'Official contact number',
                    controller: _phoneController,
                    isPhone: true,
                    validator: (value) => value!.isEmpty ? 'Contact Number is required' : null,
                  ),
                  const SizedBox(height: 10),
                  CustomTextField(
                    icon: Icons.language_outlined,
                    label: 'Company Website (Optional)',
                    hint: 'e.g. www.company.com',
                    controller: _websiteController,
                  ),
                  const SizedBox(height: 18),

                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E1E1E),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.orange.withOpacity(0.4)),
                    ),
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.verified_user_outlined, color: Colors.orange, size: 24),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Are you a large enterprise or recruitment agency? Request an account here. Our team will verify and securely contact you from:\n\n📞 0703907100\n✉️ pasiduvidushan645@gmail.com\n\nFor personal use, please use the Personal tab.',
                            style: TextStyle(color: Colors.white70, fontSize: 13, height: 1.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),
        
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 15.0),
          width: double.infinity,
          child: SizedBox(
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF25D366),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: _isLoading ? null : _handleRequestAccount,
              child: _isLoading
                  ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.black, strokeWidth: 2))
                  : const Text('Request Account', style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
        ),
      ],
    );
  }
}