import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      children: [
        Row(children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)]),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(Icons.movie_creation_outlined, color: Colors.white),
          ),
          const SizedBox(width: 12),
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('AI HOLLYWOOD', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, letterSpacing: 1.1)),
            Text('VIDEO STUDIO', style: TextStyle(fontSize: 11, color: Colors.white60, letterSpacing: 2.2)),
          ])),
          const Icon(Icons.account_circle_outlined, size: 30),
        ]),
        const SizedBox(height: 28),
        const Text('Your creative studio', style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Plan scenes, manage characters and prepare your next video.', style: TextStyle(color: Colors.white60, height: 1.4)),
        const SizedBox(height: 22),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Row(children: [Icon(Icons.auto_awesome, color: Color(0xFFC4B5FD)), SizedBox(width: 8), Text('START A NEW PROJECT', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1))]),
              const SizedBox(height: 12),
              const Text('Turn your story into a scene-by-scene video plan.', style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 18),
              SizedBox(width: double.infinity, child: FilledButton.icon(
                onPressed: () => Navigator.of(context).maybePop(),
                icon: const Icon(Icons.add),
                label: const Text('Create a video'),
              )),
            ]),
          ),
        ),
        const SizedBox(height: 22),
        const Text('WORKSPACE', style: TextStyle(color: Colors.white54, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
        const SizedBox(height: 12),
        const Row(children: [
          Expanded(child: _StatCard(icon: Icons.movie_outlined, number: '0', label: 'Projects')),
          SizedBox(width: 10),
          Expanded(child: _StatCard(icon: Icons.image_outlined, number: '0', label: 'References')),
          SizedBox(width: 10),
          Expanded(child: _StatCard(icon: Icons.mic_none, number: '0', label: 'Voice presets')),
        ]),
        const SizedBox(height: 24),
        const Text('PRODUCTION FLOW', style: TextStyle(color: Colors.white54, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
        const SizedBox(height: 12),
        const _FlowRow(number: '01', title: 'Write your story', subtitle: 'Enter a story or start from a topic.', icon: Icons.edit_note),
        const _FlowRow(number: '02', title: 'Build your scenes', subtitle: 'Review scene order, dialogue and references.', icon: Icons.video_camera_back_outlined),
        const _FlowRow(number: '03', title: 'Prepare your video', subtitle: 'Generation and export services can be connected later.', icon: Icons.high_quality_outlined),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon; final String number; final String label;
  const _StatCard({required this.icon, required this.number, required this.label});
  @override
  Widget build(BuildContext context) => Card(child: Padding(
    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
    child: Column(children: [Icon(icon, color: const Color(0xFFC4B5FD)), const SizedBox(height: 8), Text(number, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), Text(label, style: const TextStyle(color: Colors.white54, fontSize: 11))]),
  ));
}

class _FlowRow extends StatelessWidget {
  final String number, title, subtitle; final IconData icon;
  const _FlowRow({required this.number, required this.title, required this.subtitle, required this.icon});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Card(child: ListTile(
      leading: CircleAvatar(backgroundColor: const Color(0xFF30264A), child: Icon(icon, color: const Color(0xFFD8B4FE))),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle, style: const TextStyle(color: Colors.white54)),
      trailing: Text(number, style: const TextStyle(color: Colors.white38, fontWeight: FontWeight.bold)),
    )),
  );
}
