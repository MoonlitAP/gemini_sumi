import 'package:flutter/material.dart';

class GiocoPage extends StatefulWidget {
  const GiocoPage({super.key});

  @override
  State<GiocoPage> createState() => _GiocoPageState();
}

class _GiocoPageState extends State<GiocoPage> {
  int punteggio = 0;

  void aggiungiPunti() {
    setState(() {
      punteggio += 10;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Gemini Sumi"), centerTitle: true),
      body: Stack(
        children: [
          Positioned.fill(child: Container(color: Colors.blueGrey.shade100)),
          Column(
            children: [
              const SizedBox(height: 20),

              Text(
                "Punteggio: $punteggio",
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              Expanded(
                child: Center(
                  child: Container(
                    width: 500,
                    height: 500,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.black, width: 3),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Center(
                      child: Text(
                        "AREA DI GIOCO",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(20),
                child: ElevatedButton(
                  onPressed: aggiungiPunti,
                  child: const Text(
                    "AGGIUNGI 10 PUNTI",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
