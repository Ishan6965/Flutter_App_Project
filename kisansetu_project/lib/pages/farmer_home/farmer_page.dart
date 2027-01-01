import 'package:kisansetu_project/widgets/farmer_header.dart';
import 'package:kisansetu_project/widgets/stat_card.dart';
import 'package:material_ui/material_ui.dart';

class FarmerPage extends StatelessWidget {
  const FarmerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const FarmerHeader(location: 'Your Location'),
              const SizedBox(height: 40),
              const Row(
                children: [
                  Expanded(child: StatCard(title: 'Active\nlistings')),
                  SizedBox(width: 12),
                  Expanded(child: StatCard(title: 'Pending\nlistings')),
                ],
              ),
              const SizedBox(height: 40),
              Center(
                child: TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text('Add Product'),
                ),
              ),
              const SizedBox(height: 40),
              const FarmerSection(title: 'My Products', content: 'PRODUCTS'),
              const SizedBox(height: 30),
              const FarmerSection(title: 'Recent Orders', content: 'Orders'),
            ],
          ),
        ),
      ),
    );
  }
}
