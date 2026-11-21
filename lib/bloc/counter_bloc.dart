import 'package:flutter_bloc/flutter_bloc.dart';

import 'counter_event.dart';

/// Holds the counter. The state is just an `int`.
///
/// The UI never changes the number itself: it adds a [CounterEvent] to the
/// bloc (the sink), and the bloc emits the new number on its stream, which
/// the [BlocBuilder] listens to.
class CounterBloc extends Bloc<CounterEvent, int> {
  CounterBloc() : super(0) {
    // Bonus: the modern `on<Event>` handler instead of the old
    // `mapEventToState`, which was removed from the bloc package.
    on<CounterEvent>((event, emit) {
      switch (event) {
        case CounterEvent.increment:
          emit(state + 1);
        case CounterEvent.decrement:
          emit(state - 1);
      }
    });
  }
}
