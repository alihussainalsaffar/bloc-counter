import 'package:bloc_counter/bloc/counter_bloc.dart';
import 'package:bloc_counter/bloc/counter_observer.dart';
import 'package:bloc_counter/main.dart';
import 'package:bloc_counter/widgets/counter_display.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

Future<CounterObserver> open(WidgetTester tester) async {
  final observer = CounterObserver();
  Bloc.observer = observer;
  await tester.pumpWidget(MyApp(observer: observer));
  await tester.pumpAndSettle();
  return observer;
}

Finder number(String value) => find.descendant(
  of: find.byType(CounterDisplay),
  matching: find.text(value),
);

void main() {
  testWidgets('the page is wrapped in a BlocProvider and shows 0', (
    tester,
  ) async {
    await open(tester);
    expect(find.byType(BlocProvider<CounterBloc>), findsOneWidget);
    expect(find.byType(BlocBuilder<CounterBloc, int>), findsOneWidget);
    expect(number('0'), findsOneWidget);
  });

  testWidgets('"+" increments the counter on screen', (tester) async {
    await open(tester);
    await tester.tap(find.byTooltip('Increment'));
    await tester.pumpAndSettle();
    expect(number('1'), findsOneWidget);
    await tester.tap(find.byTooltip('Increment'));
    await tester.tap(find.byTooltip('Increment'));
    await tester.pumpAndSettle();
    expect(number('3'), findsOneWidget);
  });

  testWidgets('bonus: "-" decrements the counter', (tester) async {
    await open(tester);
    await tester.tap(find.byTooltip('Increment'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Decrement'));
    await tester.tap(find.byTooltip('Decrement'));
    await tester.pumpAndSettle();
    expect(number('-1'), findsOneWidget);
  });

  testWidgets('the BlocObserver log on screen follows each tap', (
    tester,
  ) async {
    await open(tester);
    expect(find.text('onCreate: CounterBloc starts at 0'), findsOneWidget);
    await tester.tap(find.byTooltip('Increment'));
    await tester.pumpAndSettle();
    expect(find.text('onTransition: increment, 0 → 1'), findsOneWidget);
    await tester.tap(find.byTooltip('Decrement'));
    await tester.pumpAndSettle();
    expect(find.text('onTransition: decrement, 1 → 0'), findsOneWidget);
  });
}
