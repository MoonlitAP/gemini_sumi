import 'package:flutter/material.dart';

import 'gioco_page.dart';
import 'enciclopedia_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // SFONDO
          Positioned.fill(
            child: Image.asset('assets/home/home_start.jpg', fit: BoxFit.cover),
          ),
          // OMBRA SCURA
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.35)),
          ),

          // CONTENUTO
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'GEMINI SUMI',
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 3,
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Un'avventura tra creature e mondi",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),

                const SizedBox(height: 60),

                SizedBox(
                  width: 250,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const GiocoPage(),
                        ),
                      );
                    },
                    child: const Text(
                      'GIOCA',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: 250,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const EnciclopediaPage(),
                        ),
                      );
                    },
                    child: const Text(
                      'ENCICLOPEDIA',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: 250,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                    onPressed: () {
                      Navigator.of(context).maybePop();
                    },
                    child: const Text(
                      'ESCI',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
