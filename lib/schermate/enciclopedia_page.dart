import 'package:flutter/material.dart';

import 'start_page.dart';

class EnciclopediaPage extends StatefulWidget {
  const EnciclopediaPage({super.key});

  @override
  State<EnciclopediaPage> createState() => _EnciclopediaPageState();
}

class _EnciclopediaPageState extends State<EnciclopediaPage> {
  int mondoCorrente = 1;

  String get immagineCorrente => "assets/enciclopedia/mondo$mondoCorrente.png";

  void prossimoMondo() {
    if (mondoCorrente < 4) {
      setState(() {
        mondoCorrente++;
      });
    }
  }

  void mondoPrecedente() {
    if (mondoCorrente > 1) {
      setState(() {
        mondoCorrente--;
      });
    }
  }

  void tornaMenu() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const StartPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Stack(
            children: [
              Positioned.fill(
                child: Image.asset(immagineCorrente, fit: BoxFit.contain),
              ),

              // =========================
              // MENU (ALTO SINISTRA)
              // =========================
              Positioned(
                left: 0,
                top: 0,
                width: constraints.maxWidth * 0.22,
                height: constraints.maxHeight * 0.15,
                child: GestureDetector(
                  onTap: tornaMenu,
                  child: Container(color: Colors.transparent),
                ),
              ),

              // =========================
              // MONDO PRECEDENTE
              // (BASSO SINISTRA)
              // =========================
              if (mondoCorrente > 1)
                Positioned(
                  left: 0,
                  bottom: 0,
                  width: constraints.maxWidth * 0.22,
                  height: constraints.maxHeight * 0.15,
                  child: GestureDetector(
                    onTap: mondoPrecedente,
                    child: Container(color: Colors.transparent),
                  ),
                ),

              // =========================
              // MONDO SUCCESSIVO
              // (BASSO DESTRA)
              // =========================
              if (mondoCorrente < 4)
                Positioned(
                  right: 0,
                  bottom: 0,
                  width: constraints.maxWidth * 0.22,
                  height: constraints.maxHeight * 0.15,
                  child: GestureDetector(
                    onTap: prossimoMondo,
                    child: Container(color: Colors.transparent),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
