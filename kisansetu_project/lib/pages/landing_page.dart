import 'package:material_ui/material_ui.dart';

import '../widgets/landing_pg_buttons.dart';
import 'login_page.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // App name
              const Text(
                'KisanSetu',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 90),

              // Image placeholder
              Container(
                height: 240,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.agriculture,
                  size: 100,
                  color: Colors.green,
                ),
              ),

              const SizedBox(height: 25),

              // Tagline
              const Text(
                'Rural to Urban',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 35),

              // Signup button
              LandingPgButton(title: 'Get Started / Sign Up', onPressed: () {}),

              const SizedBox(height: 15),

              // Login button
              LandingPgButton(
                title: 'Login / Sign In',
                isPrimary: false,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                  );
                },
              ),

              const SizedBox(height: 35),

              // About and Help
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(
                    onPressed: () {},
                    child: const Text('About KisanSetu'),
                  ),
                  TextButton(onPressed: () {}, child: const Text('Help')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
