import 'package:flutter/material.dart';
import 'package:karangsegar/pages/HomePage.dart';

void main() {
  runApp(const DesaKarangsegarApp());
}

class DesaKarangsegarApp extends StatelessWidget {
  const DesaKarangsegarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Desa Karangsegar',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Segoe UI',
        scaffoldBackgroundColor: const Color(0xFFF8FAF9),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
          headlineMedium: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          bodyLarge: TextStyle(
            fontSize: 16,
            height: 1.6,
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}