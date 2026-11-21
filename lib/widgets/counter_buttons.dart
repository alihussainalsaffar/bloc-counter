import 'package:flutter/material.dart';

import '../bloc/counter_bloc.dart';
import '../bloc/counter_event.dart';

/// The "+" and "-" buttons. They only add events to the bloc.
class CounterButtons extends StatelessWidget {
  final CounterBloc bloc;

  const CounterButtons({super.key, required this.bloc});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FloatingActionButton(
          heroTag: 'increment',
          tooltip: 'Increment',
          onPressed: () => bloc.add(CounterEvent.increment),
          child: const Icon(Icons.add),
        ),
        const SizedBox(height: 12),
        FloatingActionButton(
          heroTag: 'decrement',
          tooltip: 'Decrement',
          onPressed: () => bloc.add(CounterEvent.decrement),
          child: const Icon(Icons.remove),
        ),
      ],
    );
  }
}
