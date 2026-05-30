import 'package:flutter/material.dart';
import 'package:news_appgetx2/page/splash_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  // Warna utama untuk aplikasi
  static const Color navy = Color(0xFF0B1F3A);
  static const Color beige = Color(0xFFF5F1E6);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'News App Najla',
      home: SplashScreenPage(),
    );
  }
}
