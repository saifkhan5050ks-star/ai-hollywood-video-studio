import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Studio'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'Settings',
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Welcome to AI Studio',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Create your next cinematic story.',
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 28),
              _buildCreateCard(
                context,
                icon: Icons.movie_creation_outlined,
                title: 'Create Long Video',
                subtitle: 'Plan a cinematic video up to 5 minutes.',
              ),
              const SizedBox(height: 14),
              _buildCreateCard(
                context,
                icon: Icons.smartphone_outlined,
                title: 'Create Short Video',
                subtitle: 'Plan a vertical video for Shorts.',
              ),
              const SizedBox(height: 14),
              _buildCreateCard(
                context,
                icon: Icons.people_outline,
                title: 'Characters',
                subtitle: 'Manage character names and reference images.',
              ),
              const SizedBox(height: 14),
              _buildCreateCard(
                context,
                icon: Icons.landscape_outlined,
                title: 'Locations',
                subtitle: 'Save locations and visual references.',
              ),
              const SizedBox(height: 14),
              _buildCreateCard(
                context,
                icon: Icons.folder_outlined,
                title: 'My Projects',
                subtitle: 'Open and manage saved projects.',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCreateCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Icon(icon, size: 32),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(subtitle),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$title will be added soon.')),
          );
        },
      ),
    );
  }
}
