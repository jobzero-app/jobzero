import 'package:flutter/material.dart';

class CallPage extends StatelessWidget {
  const CallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Text(
          'This is Call Page', 
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
      ),
    );
  }
}