import 'package:flutter/material.dart';
import 'package:news_appgetx2/main.dart';
import 'package:news_appgetx2/page/home_page.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  static const Duration splashDuration = Duration(seconds: 3);

  Future<void> _Next() async {
    await Future<void>.delayed(splashDuration);

    // if mounted ini adalah kondisi dimana widget masih berada di dalam widget tree
    // atau dengan kata lain widget masih aktif dan bisa menerima update.
    // jika widget sudah tidak berada di dalam widget tree,
    // maka mounted akan bernilai false dan kita tidak bisa melakukan update.
    // jadi dengan menggunakan mounted, kita memastikan hanya update widget yang masih aktif.
    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (context) => HomePageScreen()),
    );
  }

  @override
  // initState adalah sesuatu yang pertama kali dijalankan ketika page dibuka
  // dan cuma dijalankan sekali saja
  void initState() {
    super.initState();
    _Next();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainApp.beige,
      body: SafeArea(
        child: Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              'assets/images/logo.png',
              width: 160,
              height: 160,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    color: MainApp.navy.withValues(alpha: 1.0),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Icon(
                    Icons.newspaper_rounded,
                    size: 65,
                    color: MainApp.navy,
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
