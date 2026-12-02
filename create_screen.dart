import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});
  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  final _story = TextEditingController();
  final _topic = TextEditingController();
  String _mode = 'Write my own story';
  String _length = 'Short';
  String _quality = '360p';
  String _format = '16:9';
  final List<XFile> _references = [];

  Future<void> _pickReference() async {
    final picker = ImagePicker();
    final images = await picker.pickMultiImage();
    if (!mounted || images.isEmpty) return;
    setState(() => _references.addAll(images));
  }

  @override
  void dispose() { _story.dispose(); _topic.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.all(20), children: [
      const Text('Create video', style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold)),
      const SizedBox(height: 6),
      const Text('Set up the story and production preferences.', style: TextStyle(color: Colors.white60)),
      const SizedBox(height: 22),
      const _SectionTitle('01', 'STORY INPUT'),
      DropdownButtonFormField<String>(
        value: _mode,
        decoration: const InputDecoration(labelText: 'Story mode'),
        items: const [DropdownMenuItem(value: 'Write my own story', child: Text('Write my own story')), DropdownMenuItem(value: 'Generate from a topic', child: Text('Generate from a topic'))],
        onChanged: (v) => setState(() => _mode = v ?? _mode),
      ),
      const SizedBox(height: 12),
      TextField(
        controller: _mode == 'Write my own story' ? _story : _topic,
        minLines: 4, maxLines: 8,
        decoration: InputDecoration(
          labelText: _mode == 'Write my own story' ? 'Your story' : 'Video topic',
          hintText: _mode == 'Write my own story' ? 'Write your story, actions and dialogue...' : 'For example: An explorer discovers a hidden city...',
          alignLabelWithHint: true,
        ),
      ),
      const SizedBox(height: 22),
      const _SectionTitle('02', 'VIDEO SETTINGS'),
      Row(children: [
        Expanded(child: _ChoiceField(label: 'Video length', value: _length, values: const ['Short', 'Long'], onChanged: (v) => setState(() => _length = v))),
        const SizedBox(width: 10),
        Expanded(child: _ChoiceField(label: 'Quality', value: _quality, values: const ['360p', '480p', '720p'], onChanged: (v) => setState(() => _quality = v))),
      ]),
      const SizedBox(height: 12),
      _ChoiceField(label: 'Aspect ratio', value: _format, values: const ['16:9', '9:16', '1:1'], onChanged: (v) => setState(() => _format = v)),
      const SizedBox(height: 22),
      const _SectionTitle('03', 'REFERENCE IMAGES'),
      Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Character and location references', style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        const Text('Add images to help keep characters and places visually consistent.', style: TextStyle(color: Colors.white54)),
        const SizedBox(height: 14),
        OutlinedButton.icon(onPressed: _pickReference, icon: const Icon(Icons.add_photo_alternate_outlined), label: const Text('Choose reference images')),
        if (_references.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 8), child: Text('${_references.length} image(s) selected', style: const TextStyle(color: Color(0xFFC4B5FD)))),
      ]))),
      const SizedBox(height: 22),
      FilledButton.icon(
        onPressed: () => showDialog<void>(context: context, builder: (context) => AlertDialog(
          title: const Text('Project setup saved in this prototype'),
          content: const Text('This build is a user-interface foundation. AI story generation and video rendering are not connected yet.'),
          actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
        )),
        icon: const Icon(Icons.play_arrow_rounded), label: const Text('Continue to scene setup'),
      ),
      const SizedBox(height: 12),
      const Text('This prototype does not generate videos yet. A generation engine and storage/export integration must be added.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white38, fontSize: 11)),
    ]);
  }
}

class _SectionTitle extends StatelessWidget {
  final String number, title;
  const _SectionTitle(this.number, this.title);
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 12), child: Row(children: [
    Text(number, style: const TextStyle(color: Color(0xFFC4B5FD), fontWeight: FontWeight.bold)),
    const SizedBox(width: 10),
    Text(title, style: const TextStyle(fontSize: 12, color: Colors.white70, letterSpacing: 1.3, fontWeight: FontWeight.bold)),
  ]));
}

class _ChoiceField extends StatelessWidget {
  final String label, value; final List<String> values; final ValueChanged<String> onChanged;
  const _ChoiceField({required this.label, required this.value, required this.values, required this.onChanged});
  @override
  Widget build(BuildContext context) => DropdownButtonFormField<String>(
    value: value, decoration: InputDecoration(labelText: label),
    items: values.map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
    onChanged: (v) { if (v != null) onChanged(v); },
  );
}
