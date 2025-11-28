import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/calculator_bloc.dart';
import 'pages/page_add.dart';
import 'pages/page_subtract.dart';
import 'pages/page_multiply.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CalculatorBloc(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "BLoC Calculator",
        theme: ThemeData(useMaterial3: true),
        initialRoute: '/add',
        routes: {
          '/add': (_) => const PageAdd(),
          '/subtract': (_) => const PageSubtract(),
          '/multiply': (_) => const PageMultiply(),
        },
      ),
    );
  }
}
