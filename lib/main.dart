import 'package:flutter/material.dart';
import 'package:ecoscan_rewards/screens/animations_demo_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AnimationsDemoScreen(), // 👈 reemplaza el Scaffold del Hello World
    );
  }
}