import 'package:flutter/material.dart';
import 'personal_signup_form.dart';
import 'company_request_form.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFF121212),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          titleSpacing: 0,
          title: const TabBar(
            indicatorColor: Color(0xFF25D366),
            labelColor: Color(0xFF25D366),
            unselectedLabelColor: Colors.white54,
            dividerColor: Colors.transparent,
            labelPadding: EdgeInsets.zero,
            labelStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            tabs: [
              Tab(text: 'Personal & Business'),
              Tab(text: 'Corporate Company'),
            ],
          ),
        ),
        body: const SafeArea(
          child: TabBarView(
            children: [
              PersonalSignupForm(),
              CompanyRequestForm(),
            ],
          ),
        ),
      ),
    );
  }
}