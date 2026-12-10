import 'package:material_ui/material_ui.dart';

import '../models/game_model.dart';
import '../widgets/number_box.dart';
import '../widgets/score_panel.dart';
import '../widgets/game_result.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  // Create game model object
  final GameModel game = GameModel();

  // Generate initial numbers when page starts
  @override
  void initState() {
    super.initState();
    game.resetGame();
  }

  // Handle user's selection
  void selectNumber(bool choseNumber1) {
    if (game.gameOver) return;

    setState(() {
      game.checkAnswer(choseNumber1);
    });
  }

  // Reset the game
  void reset() {
    setState(() {
      game.resetGame();
    });
  }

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

            // Round counter
            Text(
              game.gameOver ? "Game Completed" : "Round ${game.round + 1} / 10",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),

            // Number boxes
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                NumberBox(
                  label: "Number 1",
                  number: game.number1,
                  onTap: () => selectNumber(true),
                ),

                NumberBox(
                  label: "Number 2",
                  number: game.number2,
                  onTap: () => selectNumber(false),
                ),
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
            ScorePanel(correct: game.correct, incorrect: game.incorrect),

            const SizedBox(height: 40),

            // Game result
            GameResult(
              message: game.gameOver
                  ? game.getResult()
                  : "Choose the larger number!",
            ),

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
                onPressed: reset,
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
