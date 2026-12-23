import 'package:material_ui/material_ui.dart';

class ResultCard extends StatelessWidget {
  final String text;
  const ResultCard({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(top: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(text, style: Theme.of(context).textTheme.titleMedium),
      ),
    );
  }
}
