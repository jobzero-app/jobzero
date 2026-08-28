import 'package:flutter/material.dart';

void main() {
  runApp(const JobZeroApp());
}

class JobZeroApp extends StatelessWidget {
  const JobZeroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'JobZero',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('JobZero'),
          backgroundColor: Colors.blueAccent,
          foregroundColor: Colors.white,
        ),
        body: const Center(
          child: Text(
            'Welcome to JobZero!',
            style: TextStyle(
              fontSize: 24, 
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}