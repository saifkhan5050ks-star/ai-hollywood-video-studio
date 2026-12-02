import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  final storyController = TextEditingController();
  final topicController = TextEditingController();

  String mode = 'Write my own story';
  String length = 'Short';
  String quality = '360p';
  String ratio = '16:9';

  final List<XFile> references = [];

  Future<void> pickImages() async {
    final picker = ImagePicker();
    final images = await picker.pickMultiImage();

    if (!mounted || images.isEmpty) return;

    setState(() {
      references.addAll(images);
    });
  }

  @override
  void dispose() {
    storyController.dispose();
    topicController.dispose();
    super.dispose();
  }

  Widget choiceField(
    String label,
    String value,
    List<String> options,
    ValueChanged<String> onChanged,
  ) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(labelText: label),
      items: options.map((option) {
        return DropdownMenuItem(
          value: option,
          child: Text(option),
        );
      }).toList(),
      onChanged: (newValue) {
        if (newValue != null) onChanged(newValue);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Create Video',
          style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),

        const Text('01 — STORY INPUT'),
        const SizedBox(height: 12),

        DropdownButtonFormField<String>(
          value: mode,
          decoration: const InputDecoration(labelText: 'Story mode'),
          items: const [
            DropdownMenuItem(
              value: 'Write my own story',
              child: Text('Write my own story'),
            ),
            DropdownMenuItem(
              value: 'Generate from a topic',
              child: Text('Generate from a topic'),
            ),
          ],
          onChanged: (value) {
            if (value != null) setState(() => mode = value);
          },
        ),

        const SizedBox(height: 12),

        TextField(
          controller: mode == 'Write my own story'
              ? storyController
              : topicController,
          minLines: 4,
          maxLines: 8,
          decoration: InputDecoration(
            labelText: mode == 'Write my own story'
                ? 'Your story'
                : 'Video topic',
            hintText: 'Write your story, actions and dialogue...',
            border: const OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 24),
        const Text('02 — VIDEO SETTINGS'),
        const SizedBox(height: 12),

        choiceField('Video length', length, ['Short', 'Long'], (v) {
          setState(() => length = v);
        }),

        const SizedBox(height: 12),

        choiceField('Quality', quality, ['360p', '480p', '720p'], (v) {
          setState(() => quality = v);
        }),

        const SizedBox(height: 12),

        choiceField('Aspect ratio', ratio, ['16:9', '9:16', '1:1'], (v) {
          setState(() => ratio = v);
        }),

        const SizedBox(height: 24),
        const Text('03 — REFERENCE IMAGES'),
        const SizedBox(height: 12),

        OutlinedButton.icon(
          onPressed: pickImages,
          icon: const Icon(Icons.add_photo_alternate),
          label: const Text('Choose reference images'),
        ),

        if (references.isNotEmpty)
          Text('${references.length} image(s) selected'),

        const SizedBox(height: 24),

        const Text(
          'Note: AI video generation is not connected yet. This screen is the app interface only.',
          style: TextStyle(color: Colors.white54),
        ),
      ],
    );
  }
}
