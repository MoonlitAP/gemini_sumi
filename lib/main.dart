import 'package:flutter/material.dart';
import 'schermate/splash_home_page.dart';

void main() {
  runApp(const GeminiSumi());
}

class GeminiSumi extends StatelessWidget {
  const GeminiSumi({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashHomePage(),
    );
  }
}
