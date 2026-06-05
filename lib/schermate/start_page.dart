import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'gioco_page.dart';
import 'enciclopedia_page.dart';
import 'impostazioni_page.dart';

class StartPage extends StatelessWidget {
  const StartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/start/start_start.png",
              fit: BoxFit.cover,
            ),
          ),

          // PLAY
          Positioned(
            left: 110,
            top: 300,
            width: 140,
            height: 140,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const GiocoPage()),
                );
              },
              child: Container(color: Colors.transparent),
            ),
          ),

          // ENCICLOPEDIA
          Positioned(
            left: 70,
            bottom: 0,
            width: 80,
            height: 80,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const EnciclopediaPage()),
                );
              },
              child: Container(color: Colors.transparent),
            ),
          ),

          // REPLAY / NUOVA PARTITA
          Positioned(
            left: 160,
            bottom: 0,
            width: 80,
            height: 80,
            child: GestureDetector(
              onTap: () async {
                final risposta = await showDialog<bool>(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: const Text(
                        "Nuova Partita",
                        style: TextStyle(
                          color: Color(0xFFFF3CAC),
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      content: const Text(
                        "Vuoi eliminare il salvataggio attuale e ricominciare da capo?",
                      ),

                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context, false);
                          },
                          child: const Text(
                            "ANNULLA",
                            style: TextStyle(
                              color: Color(0xFFFF80BF),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        TextButton(
                          onPressed: () {
                            Navigator.pop(context, true);
                          },
                          child: const Text(
                            "CONTINUA",
                            style: TextStyle(
                              color: Color(0xFFFF3CAC),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                );

                if (risposta == true) {
                  final prefs = await SharedPreferences.getInstance();

                  await prefs.clear();

                  if (context.mounted) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const GiocoPage()),
                    );
                  }
                }
              },
              child: Container(color: Colors.transparent),
            ),
          ),

          // IMPOSTAZIONI
          Positioned(
            right: 70,
            bottom: 0,
            width: 80,
            height: 80,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ImpostazioniPage()),
                );
              },
              child: Container(color: Colors.transparent),
            ),
          ),
        ],
      ),
    );
  }
}
