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
        cardTheme: CardTheme(
          color: const Color(0xFF191927),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFF29293B)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF191927),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF343449)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF343449)),
          ),
        ),
      ),
      home: const StudioShell(),
    );
  }
}
