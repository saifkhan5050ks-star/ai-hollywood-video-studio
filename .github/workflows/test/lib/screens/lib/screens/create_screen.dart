import 'package:flutter/material.dart';

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  String videoType = 'Long Video';
  String quality = '1080p';
  String creationMode = 'Automatic';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Video'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Video Type',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            value: videoType,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(
                value: 'Long Video',
                child: Text('Long Video - Up to 5 Minutes'),
              ),
              DropdownMenuItem(
                value: 'Short Video',
                child: Text('Short Video'),
              ),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() => videoType = value);
              }
            },
          ),
          const SizedBox(height: 24),
          const Text(
            'Video Quality',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            value: quality,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(value: '720p', child: Text('720p HD')),
              DropdownMenuItem(value: '1080p', child: Text('1080p Full HD')),
              DropdownMenuItem(value: '4K', child: Text('4K Ultra HD')),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() => quality = value);
              }
            },
          ),
          const SizedBox(height: 24),
          const Text(
            'Creation Mode',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            value: creationMode,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(
                value: 'Automatic',
                child: Text('Automatic'),
              ),
              DropdownMenuItem(
                value: 'Manual',
                child: Text('Manual'),
              ),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() => creationMode = value);
              }
            },
          ),
          const SizedBox(height: 32),
          FilledButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Video creation setup saved.'),
                ),
              );
            },
            icon: const Icon(Icons.check),
            label: const Text('Save Settings'),
          ),
        ],
      ),
    );
  }
}
