import 'package:flutter/material.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        Text(
          'My Projects',
          style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        Text(
          'Your saved video projects will appear here.',
          style: TextStyle(color: Colors.white60),
        ),
        SizedBox(height: 28),
        Card(
          child: Padding(
            padding: EdgeInsets.all(30),
            child: Column(
              children: [
                Icon(Icons.video_library_outlined, size: 48),
                SizedBox(height: 14),
                Text(
                  'No projects yet',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text('Start a new project from the Create tab.'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
