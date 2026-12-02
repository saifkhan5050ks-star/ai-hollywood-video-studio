import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        Text(
          'Settings',
          style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        Text(
          'Personal studio preferences.',
          style: TextStyle(color: Colors.white60),
        ),
        SizedBox(height: 20),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: Icon(Icons.language),
                title: Text('Interface language'),
                subtitle: Text('English'),
              ),
              Divider(),
              ListTile(
                leading: Icon(Icons.high_quality),
                title: Text('Default video quality'),
                subtitle: Text('360p'),
              ),
              Divider(),
              ListTile(
                leading: Icon(Icons.save_alt),
                title: Text('Save video to gallery'),
                subtitle: Text('Planned'),
              ),
              Divider(),
              ListTile(
                leading: Icon(Icons.delete_outline),
                title: Text('Delete app copy'),
                subtitle: Text('Keep gallery copy safe — planned'),
              ),
            ],
          ),
        ),
        SizedBox(height: 18),
        Text(
          'AI generation, video export and gallery saving are not active yet.',
          style: TextStyle(color: Colors.white54, fontSize: 12),
        ),
      ],
    );
  }
}
