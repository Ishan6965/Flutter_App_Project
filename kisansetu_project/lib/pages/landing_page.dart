import 'package:kisansetu_project/pages/about_section.dart';
import 'package:material_ui/material_ui.dart';

import 'package:kisansetu_project/pages/signup_page.dart';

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
                style: TextStyle(
                  fontSize: 32,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 90),

              // Display logo.jpeg here
              Image.asset(
                'assets/images/logo.jpeg',
                height: 240,
                width: double.infinity,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 25),

              // Tagline
              // Tagline
              const Text(
                'Rural to Urban',
                style: TextStyle(
                  fontSize: 24,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontStyle: FontStyle.italic,
                ),
              ),

              const SizedBox(height: 35),

              // Signup button
              LandingPgButton(
                title: 'Get Started / Sign Up',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SignupPage()),
                  );
                },
              ),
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
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AboutSection(),
                        ),
                      );
                    },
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
