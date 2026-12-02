import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: const [
    Text('Settings', style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold)),
    SizedBox(height: 6),
    Text('Personal studio preferences.', style: TextStyle(color: Colors.white60)),
    SizedBox(height: 20),
    Card(child: Column(children: [
      ListTile(leading: Icon(Icons.language), title: Text('Interface language'), subtitle: Text('English')),
      Divider(height: 1, color: Color(0xFF29293B)),
      ListTile(leading: Icon(Icons.high_quality_outlined), title: Text('Default output quality'), subtitle: Text('360p')),
      Divider(height: 1, color: Color(0xFF29293B)),
      ListTile(leading: Icon(Icons.save_alt), title: Text('Export preference'), subtitle: Text('Save Video — planned')),
      Divider(height: 1, color: Color(0xFF29293B)),
      ListTile(leading: Icon(Icons.delete_outline), title: Text('Delete app copy'), subtitle: Text('Keep gallery copy safe — planned')),
    ])),
    SizedBox(height: 18),
    Text('AI generation, video export, gallery saving and app-copy deletion require implementation and testing before production use.', style: TextStyle(color: Colors.white38, fontSize: 12, height: 1.4)),
  ]);
}
