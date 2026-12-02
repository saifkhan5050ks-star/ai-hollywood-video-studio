import 'package:flutter/material.dart';
import 'screens/studio_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const HollywoodStudioApp());
}

class HollywoodStudioApp extends StatelessWidget {
  const HollywoodStudioApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF8B5CF6);
    return MaterialApp(
      title: 'AI Hollywood Video Studio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.dark,
          surface: const Color(0xFF151522),
        ),
        scaffoldBackgroundColor: const Color(0xFF0D0D16),
      ),
      home: const StudioShell(),
    );
  }
}
