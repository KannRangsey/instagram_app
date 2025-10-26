import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/app/views/login/login.dart';

class Flastscreen extends StatefulWidget {
  const Flastscreen({super.key});

  @override
  State<Flastscreen> createState() => _FlastscreenState();
}

class _FlastscreenState extends State<Flastscreen> {
  @override
  void initState() {
    super.initState();
    // After 3 seconds, navigate to Login page
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Login()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // optional background
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo
            Image.network(
              'https://upload.wikimedia.org/wikipedia/commons/a/a5/Instagram_icon.png',
              width: 100,
              height: 100,
            ),
            const SizedBox(height: 100),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.redAccent),
            ),
          ],
        ),
      ),
    );
  }
}
