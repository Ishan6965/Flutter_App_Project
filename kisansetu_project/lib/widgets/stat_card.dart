import 'package:material_ui/material_ui.dart';

// Small grey box used on both pages
class StatCard extends StatelessWidget {
  const StatCard({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.grey.shade300,
      child: Text(title, style: const TextStyle(fontSize: 18)),
    );
  }
}
