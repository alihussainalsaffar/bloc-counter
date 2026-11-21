import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/counter_bloc.dart';
import '../bloc/counter_observer.dart';
import 'counter_buttons.dart';
import 'counter_display.dart';
import 'observer_log.dart';

class Home extends StatelessWidget {
  final CounterObserver observer;

  const Home({super.key, required this.observer});

  @override
  Widget build(BuildContext context) {
    // The CounterBloc that BlocProvider created above this page.
    final CounterBloc counterBloc = BlocProvider.of<CounterBloc>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Bloc Counter')),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'You have pushed the button this many times:',
                      style: Theme.of(context).textTheme.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    const CounterDisplay(),
                  ],
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: ObserverLog(observer: observer),
            ),
          ],
        ),
      ),
      floatingActionButton: CounterButtons(bloc: counterBloc),
    );
  }
}
