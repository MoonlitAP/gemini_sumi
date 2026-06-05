import 'package:flutter/material.dart';

class GiocoPage extends StatelessWidget {
  const GiocoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Gioco")),
      body: const Center(
        child: Text(
          "MONDO 1",
          style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
