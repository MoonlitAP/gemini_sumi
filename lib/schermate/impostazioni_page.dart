import 'package:flutter/material.dart';

class ImpostazioniPage extends StatefulWidget {
  const ImpostazioniPage({super.key});

  @override
  State<ImpostazioniPage> createState() => _ImpostazioniPageState();
}

class _ImpostazioniPageState extends State<ImpostazioniPage> {
  bool musicaAttiva = true;
  bool effettiAttivi = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5FA),

      appBar: AppBar(
        title: const Text("Impostazioni"),
        centerTitle: true,
        backgroundColor: const Color(0xFFFF3CAC),
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              child: SwitchListTile(
                title: const Text("Musica"),
                value: musicaAttiva,
                activeColor: const Color(0xFFFF3CAC),
                onChanged: (value) {
                  setState(() {
                    musicaAttiva = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 10),

            Card(
              child: SwitchListTile(
                title: const Text("Effetti Sonori"),
                value: effettiAttivi,
                activeColor: const Color(0xFFFF3CAC),
                onChanged: (value) {
                  setState(() {
                    effettiAttivi = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 40),

            const Text(
              "GEMINI SUMI",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFFFF3CAC),
              ),
            ),

            const SizedBox(height: 10),

            const Text("Versione 1.0", style: TextStyle(fontSize: 18)),

            const Spacer(),

            SizedBox(
              width: 220,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF3CAC),
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  "TORNA AL MENU",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
