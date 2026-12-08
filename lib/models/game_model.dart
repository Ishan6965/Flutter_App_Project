import 'dart:math';

class GameModel {
  // Random number generator
  final Random random = Random();

  // Game numbers
  int number1 = 0;
  int number2 = 0;

  // Score counters
  int correct = 0;
  int incorrect = 0;

  // Round counter
  int round = 0;

  // Game status
  bool gameOver = false;

  // Generate two random numbers
  void generateNumbers() {
    number1 = random.nextInt(100) + 1;
    number2 = random.nextInt(100) + 1;

    // Repeat if both numbers are equal
    while (number1 == number2) {
      number2 = random.nextInt(100) + 1;
    }
  }

  // Check user's selection
  void checkAnswer(bool choseNumber1) {
    if (gameOver) return;

    // Determine the correct answer
    bool number1IsGreater = number1 > number2;

    if (choseNumber1 == number1IsGreater) {
      correct++;
    } else {
      incorrect++;
    }

    round++;

    // Check whether 10 rounds are completed
    if (round >= 10) {
      gameOver = true;
    } else {
      generateNumbers();
    }
  }

  // Determine final result
  String getResult() {
    if (correct > incorrect) {
      return "You Won!";
    } else {
      return "You Lose!";
    }
  }

  // Reset the game
  void resetGame() {
    correct = 0;
    incorrect = 0;
    round = 0;
    gameOver = false;

    generateNumbers();
  }
}
