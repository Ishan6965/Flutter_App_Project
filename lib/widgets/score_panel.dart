import 'package:material_ui/material_ui.dart';

class ScorePanel extends StatelessWidget {
  final int correct;
  final int incorrect;

  const ScorePanel({super.key, required this.correct, required this.incorrect});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Text("Correct : $correct", style: const TextStyle(fontSize: 20)),
          const SizedBox(height: 15),
          Text("Incorrect : $incorrect", style: const TextStyle(fontSize: 20)),
        ],
      ),
    );
  }
}
