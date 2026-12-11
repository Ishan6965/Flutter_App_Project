import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'onboarding/onboarding_page1.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo placeholder
            const Icon(Icons.agriculture, size: 100, color: Colors.green),

            const SizedBox(height: 20),

            // App name
            const Text(
              'KisanSetu',
              style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            // Tagline
            const Text('Rural to Urban', style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
