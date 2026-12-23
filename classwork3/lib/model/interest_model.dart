class InterestModel {
  final double principal;
  final double rate; // percent per year
  final double time; // years
  InterestModel(this.principal, this.rate, this.time);

  double simpleInterest() => principal * rate * time / 100;
  double totalAmount() => principal + simpleInterest();
}
