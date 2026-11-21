import 'package:bloc_counter/bloc/counter_bloc.dart';
import 'package:bloc_counter/bloc/counter_event.dart';
import 'package:bloc_counter/bloc/counter_observer.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the counter starts at 0', () {
    final bloc = CounterBloc();
    expect(bloc.state, 0);
    bloc.close();
  });

  blocTest<CounterBloc, int>(
    'increment adds 1 each time',
    build: CounterBloc.new,
    act: (bloc) => bloc
      ..add(CounterEvent.increment)
      ..add(CounterEvent.increment)
      ..add(CounterEvent.increment),
    expect: () => [1, 2, 3],
  );

  blocTest<CounterBloc, int>(
    'decrement takes 1 away, and can go below 0',
    build: CounterBloc.new,
    act: (bloc) => bloc
      ..add(CounterEvent.increment)
      ..add(CounterEvent.decrement)
      ..add(CounterEvent.decrement),
    expect: () => [1, 0, -1],
  );

  test('the BlocObserver sees the bloc start, change and close', () async {
    final observer = CounterObserver();
    Bloc.observer = observer;
    final bloc = CounterBloc();
    bloc.add(CounterEvent.increment);
    await Future<void>.delayed(Duration.zero);
    await bloc.close();

    final lines = observer.log.value.reversed.toList();
    expect(lines.first, 'onCreate: CounterBloc starts at 0');
    expect(lines, contains('onTransition: increment, 0 → 1'));
    expect(lines.last, 'onClose: CounterBloc');
  });
}
