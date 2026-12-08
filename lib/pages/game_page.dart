import 'package:material_ui/material_ui.dart';

import '../models/game_model.dart';

import '../widgets/number_box.dart';
import '../widgets/score_panel.dart';
import '../widgets/game_result.dart';

class GamePage extends StatelessWidget {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F8),

      appBar: AppBar(
        title: const Text(
          "Number Generator",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF3949AB),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const SizedBox(height: 50),

            // Number boxes
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                NumberBox(label: "Number 1", number: 76, onTap: () {}),

                NumberBox(label: "Number 2", number: 6, onTap: () {}),
              ],
            ),

            const SizedBox(height: 60),

            // Result heading
            const Text(
              "RESULT",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3949AB),
              ),
            ),

            const SizedBox(height: 20),

            // Score panel
            const ScorePanel(correct: 0, incorrect: 0),

            const SizedBox(height: 40),

            // Game result
            const GameResult(message: "Ready to Play!"),

            const Spacer(),

            // Reset button
            SizedBox(
              width: 180,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3949AB),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {},
                child: const Text(
                  "RESET",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
