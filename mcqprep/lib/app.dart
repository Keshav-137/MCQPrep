import 'package:flutter/material.dart';

import 'features/demo/glass_demo_screen.dart';
import 'ui/glass/glass_background.dart';
import 'ui/theme/app_theme.dart';

class QuizGlassApp extends StatelessWidget {
  const QuizGlassApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QuizGlass',
      debugShowCheckedModeBanner: false,
      theme: QuizGlassTheme.dark,
      darkTheme: QuizGlassTheme.dark,
      themeMode: ThemeMode.dark,
      home: const GlassBackground(child: GlassDemoScreen()),
    );
  }
}
