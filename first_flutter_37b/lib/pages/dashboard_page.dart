import 'package:material_ui/material_ui.dart';
import 'package:first_flutter_37b/pages/arithmetic_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  ButtonStyle _dashboardButtonStyle() {
    return ElevatedButton.styleFrom(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
      textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 32),
            ElevatedButton(
              style: _dashboardButtonStyle(),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ArithmeticPage(),
                  ),
                );
              },
              child: const Text("Arithmetic"),
            ),
            const SizedBox(height: 14),
            ElevatedButton(
              style: _dashboardButtonStyle(),
              onPressed: () {
                // TODO: Navigate to Simple Interest page
              },
              child: const Text("Simple Interest"),
            ),
            const SizedBox(height: 14),
            ElevatedButton(
              style: _dashboardButtonStyle(),
              onPressed: () {
                // TODO: Navigate to Area of Circle page
              },
              child: const Text("Area of Circle"),
            ),
          ],
        ),
      ),
    );
  }
}
