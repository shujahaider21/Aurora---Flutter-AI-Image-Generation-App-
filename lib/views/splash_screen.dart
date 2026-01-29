import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../widgets/custom_loader.dart';
import 'main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Navigate after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      // Use off to remove Splash from history
      if (mounted) {
        Get.off(() => const MainScreen());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "AURORA",
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 5,
                  color: Theme.of(context).primaryColor,
                ),
              ).animate().fadeIn(duration: 1000.ms).scale(),
              const SizedBox(height: 20),
              Text(
                "AI Imagination Engine",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ).animate().fadeIn(delay: 500.ms),
              const SizedBox(height: 50),
              const CustomLoader(size: 40),
            ],
          ),
        ),
      ),
    );
  }
}
