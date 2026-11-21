import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/counter_bloc.dart';
import 'bloc/counter_observer.dart';
import 'widgets/home.dart';

void main() {
  final observer = CounterObserver();
  // Every bloc in the app reports its changes to this observer.
  Bloc.observer = observer;
  runApp(MyApp(observer: observer));
}

class MyApp extends StatelessWidget {
  final CounterObserver observer;

  const MyApp({super.key, required this.observer});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bloc Counter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF6750A4)),
      darkTheme: ThemeData(
        colorSchemeSeed: const Color(0xFF6750A4),
        brightness: Brightness.dark,
      ),
      // BlocProvider creates the CounterBloc and hands it to Home and below.
      home: BlocProvider<CounterBloc>(
        create: (context) => CounterBloc(),
        child: Home(observer: observer),
      ),
    );
  }
}
