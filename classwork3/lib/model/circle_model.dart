import 'dart:math';

class CircleModel {
  final double radius;
  CircleModel(this.radius);

  double area() => pi * radius * radius;
}
