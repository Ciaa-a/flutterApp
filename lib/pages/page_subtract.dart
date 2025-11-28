import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modul1/bloc/calculator_bloc.dart';
import 'package:modul1/event/calculator_event.dart';
import 'package:modul1/state/calculator_state.dart';

class PageSubtract extends StatefulWidget {
  const PageSubtract({super.key});

  @override
  State<PageSubtract> createState() => _PageSubtractState();
}

class _PageSubtractState extends State<PageSubtract> {
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pengurangan")),
      body: BlocBuilder<CalculatorBloc, CalculatorState>(
        builder: (context, state) {
          return _content(context, state.number);
        },
      ),
    );
  }

  Widget _content(BuildContext context, int number) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Angka: $number", style: TextStyle(fontSize: 26)),
          TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: "Masukkan angka"),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              final input = int.tryParse(controller.text) ?? 0;
              context.read<CalculatorBloc>().add(SubtractNumber(input));
            },
            child: Text("Kurangi"),
          ),
          SizedBox(height: 20),
          _navButtons(context),
        ],
      ),
    );
  }

  Widget _navButtons(BuildContext ctx) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TextButton(
            onPressed: () => Navigator.pushNamed(ctx, '/add'),
            child: Text("Ke Penjumlahan")),
        TextButton(
            onPressed: () => Navigator.pushNamed(ctx, '/multiply'),
            child: Text("Ke Perkalian")),
      ],
    );
  }
}
