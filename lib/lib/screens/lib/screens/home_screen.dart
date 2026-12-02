import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'AI HOLLYWOOD VIDEO STUDIO',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 25),
        const Text(
          'Your creative studio',
          style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        const Text(
          'Create stories, build scenes and manage your video projects.',
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 25),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.movie_creation_outlined, size: 40),
                const SizedBox(height: 12),
                const Text(
                  'START A NEW PROJECT',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text('Turn your story into a scene-by-scene video plan.'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 25),
        const Text(
          'PRODUCTION FLOW',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const ListTile(
          leading: Icon(Icons.edit_note),
          title: Text('01 — Write your story'),
        ),
        const ListTile(
          leading: Icon(Icons.video_camera_back),
          title: Text('02 — Build your scenes'),
        ),
        const ListTile(
          leading: Icon(Icons.high_quality),
          title: Text('03 — Prepare your video'),
        ),
      ],
    );
  }
}
