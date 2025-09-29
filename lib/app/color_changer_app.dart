import 'package:flutter/material.dart';
import 'package:random_color_changer_test_task/features/color_changer/presentation/screens/color_changer_home_page.dart';

/// Root widget for the Color Changer application.
class ColorChangerApp extends StatelessWidget {
  /// Creates the root [ColorChangerApp].
  const ColorChangerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Color Changer App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ColorChangerHomePage(),
    );
  }
}
