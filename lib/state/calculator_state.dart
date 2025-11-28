abstract class CalculatorState {
  final int number;
  CalculatorState(this.number);
}

class CalculatorInitial extends CalculatorState {
  CalculatorInitial() : super(0);
}

class CalculatorUpdate extends CalculatorState {
  CalculatorUpdate(int number) : super(number);
}
