class ArithmeticModel {
  final double first;
  final double second;
  ArithmeticModel(this.first, this.second);

  double add() => first + second;
  double subtract() => first - second;
  double multiply() => first * second;

  // Returns null because division by zero is undefined.
  double? divide() => second == 0 ? null : first / second;
}
