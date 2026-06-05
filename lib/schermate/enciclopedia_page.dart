import 'package:flutter/material.dart';

class EnciclopediaPage extends StatelessWidget {
  const EnciclopediaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final creature = ["Mondo 1", "Mondo 2", "Mondo 3", "Mondo 4"];
    return Scaffold(
      appBar: AppBar(title: const Text("Enciclopedia"), centerTitle: true),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: creature.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            elevation: 5,
            child: ListTile(
              leading: CircleAvatar(child: Text("${index + 1}")),
              title: Text(
                creature[index],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text("Creatura sbloccabile durante il gioco"),
            ),
          );
        },
      ),
    );
  }
}
