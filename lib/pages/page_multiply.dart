import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modul1/bloc/calculator_bloc.dart';
import 'package:modul1/event/calculator_event.dart';
import 'package:modul1/state/calculator_state.dart';

class PageMultiply extends StatefulWidget {
  const PageMultiply({super.key});

  @override
  State<PageMultiply> createState() => _PageMultiplyState();
}

class _PageMultiplyState extends State<PageMultiply> {
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Perkalian")),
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
              context.read<CalculatorBloc>().add(MultiplyNumber(input));
            },
            child: Text("Kali"),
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
            onPressed: () => Navigator.pushNamed(ctx, '/subtract'),
            child: Text("Ke Pengurangan")),
      ],
    );
  }
}
