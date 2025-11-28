import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modul1/event/calculator_event.dart';
import 'package:modul1/state/calculator_state.dart';

class CalculatorBloc extends Bloc<CalculatorEvent, CalculatorState> {
  int number = 0;

  CalculatorBloc() : super(CalculatorInitial()) {
    on<AddNumber>((event, emit) {
      number += event.value;
      emit(CalculatorUpdate(number));
    });

    on<SubtractNumber>((event, emit) {
      number -= event.value;
      emit(CalculatorUpdate(number));
    });

    on<MultiplyNumber>((event, emit) {
      number *= event.value;
      emit(CalculatorUpdate(number));
    });
  }
}
