import 'package:flutter/material.dart';
import 'package:untitled1/signup_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      title: 'Flutter Integration',
      theme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
      home: const SignupScreen(),
    );
  }
}
