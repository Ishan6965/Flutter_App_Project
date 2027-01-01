import 'package:material_ui/material_ui.dart';

class FarmerHeader extends StatelessWidget {
  const FarmerHeader({super.key, required this.location});

  final String location;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Hello Farmer', style: TextStyle(fontSize: 20)),
        const SizedBox(height: 12),
        Text('Location: $location'),
      ],
    );
  }
}

class FarmerSection extends StatelessWidget {
  const FarmerSection({super.key, required this.title, required this.content});

  final String title;
  final String content;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(title, style: const TextStyle(fontSize: 22)),
        const SizedBox(height: 20),
        Text(
          content,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
