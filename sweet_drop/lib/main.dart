import 'package:flutter/material.dart';
import 'login_screen.dart';

void main() {
  runApp(const SweetDropApp());
}

class SweetDropApp extends StatelessWidget {
  const SweetDropApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}

