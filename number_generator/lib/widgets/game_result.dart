import 'package:material_ui/material_ui.dart';

class GameResult extends StatelessWidget {
  final String message;

  const GameResult({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Text(
      message,
      style: const TextStyle(
        fontSize: 25,
        fontWeight: FontWeight.bold,
        color: Color(0xFF3949AB),
      ),
    );
  }
}
