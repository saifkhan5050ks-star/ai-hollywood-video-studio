import 'package:flutter/material.dart';

class VoicesScreen extends StatelessWidget {
  const VoicesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final groups = [
      ('Male voices', 'Standard male voice presets will be added when a voice provider is connected.', Icons.record_voice_over),
      ('Female voices', 'Standard female voice presets will be added when a voice provider is connected.', Icons.face_3_outlined),
      ('Deep and character voices', 'Deep, elderly, child and creature voice categories are planned.', Icons.graphic_eq),
      ('Creature and animal sounds', 'Animal calls, roars and fantasy creature sounds are planned.', Icons.pets_outlined),
    ];
    return ListView(padding: const EdgeInsets.all(20), children: [
      const Text('Voice library', style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold)),
      const SizedBox(height: 6),
      const Text('Organize voice categories for your characters.', style: TextStyle(color: Colors.white60)),
      const SizedBox(height: 20),
      ...groups.map((g) => Card(child: ListTile(
        leading: CircleAvatar(backgroundColor: const Color(0xFF30264A), child: Icon(g.$3, color: const Color(0xFFD8B4FE))),
        title: Text(g.$1, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(g.$2, style: const TextStyle(color: Colors.white54)),
        isThreeLine: true,
        trailing: const Icon(Icons.lock_outline, color: Colors.white38),
      ))),
      const SizedBox(height: 10),
      const Text('Voice playback and voice cloning are not active in this prototype.', style: TextStyle(color: Colors.white38, fontSize: 11)),
    ]);
  }
}
