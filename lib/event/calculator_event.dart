abstract class CalculatorEvent {}

class AddNumber extends CalculatorEvent {
  final int value;
  AddNumber(this.value);
}

class SubtractNumber extends CalculatorEvent {
  final int value;
  SubtractNumber(this.value);
}

class MultiplyNumber extends CalculatorEvent {
  final int value;
  MultiplyNumber(this.value);
}
