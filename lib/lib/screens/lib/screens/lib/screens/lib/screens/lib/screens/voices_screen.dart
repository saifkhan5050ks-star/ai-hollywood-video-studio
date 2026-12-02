import 'package:flutter/material.dart';

class VoicesScreen extends StatelessWidget {
  const VoicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        Text(
          'Voice Library',
          style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        Text(
          'Voice categories for your characters.',
          style: TextStyle(color: Colors.white60),
        ),
        SizedBox(height: 20),
        Card(
          child: ListTile(
            leading: Icon(Icons.record_voice_over),
            title: Text('Male voices'),
            subtitle: Text('Male voice presets — planned'),
          ),
        ),
        Card(
          child: ListTile(
            leading: Icon(Icons.face),
            title: Text('Female voices'),
            subtitle: Text('Female voice presets — planned'),
          ),
        ),
        Card(
          child: ListTile(
            leading: Icon(Icons.graphic_eq),
            title: Text('Deep and character voices'),
            subtitle: Text('Character voices — planned'),
          ),
        ),
        Card(
          child: ListTile(
            leading: Icon(Icons.pets),
            title: Text('Creature and animal sounds'),
            subtitle: Text('Creature sounds — planned'),
          ),
        ),
      ],
    );
  }
}
