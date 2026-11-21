# Bloc Counter

A counter app built with the **BLoC** pattern and the
[`flutter_bloc`](https://pub.dev/packages/flutter_bloc) package. Tap **+** to
count up and **−** to count down (bonus). The number on screen updates by
itself whenever the bloc emits a new state, and a small panel shows what the
`BlocObserver` sees.

## How BLoC works here

```
 "+" button ──add(CounterEvent.increment)──▶ CounterBloc ──emit(state + 1)──▶ BlocBuilder ──▶ number on screen
                     (sink)                 (business logic)      (stream)
                                                   │
                                                   └── every change ──▶ CounterObserver (BlocObserver)
```

- The UI never changes the number. It only **adds events** to the bloc.
- `CounterBloc` decides the new state and **emits** it on its stream.
- `BlocBuilder` listens to that stream and rebuilds only the number.
- `BlocProvider` creates the bloc once and gives it to every widget below.
- `CounterObserver` (a `BlocObserver`) is told about every create, transition
  and close, and prints them.

## Structure

```
lib/
├── bloc/
│   ├── counter_bloc.dart      # CounterBloc extends Bloc<CounterEvent, int>
│   ├── counter_event.dart     # enum CounterEvent { increment, decrement }
│   └── counter_observer.dart  # CounterObserver extends BlocObserver
├── widgets/
│   ├── home.dart              # Home: gets the CounterBloc with BlocProvider.of
│   ├── counter_display.dart   # BlocBuilder<CounterBloc, int> showing the number
│   ├── counter_buttons.dart   # "+" and "-" buttons that add events
│   └── observer_log.dart      # shows the latest BlocObserver lines
└── main.dart                  # Bloc.observer, MyApp, BlocProvider<CounterBloc>
```

## The code that matters

`bloc/counter_event.dart`

```dart
enum CounterEvent { increment, decrement }
```

`bloc/counter_bloc.dart`: the modern `on<Event>` syntax (bonus), since
`mapEventToState` was removed from the bloc package:

```dart
class CounterBloc extends Bloc<CounterEvent, int> {
  CounterBloc() : super(0) {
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
```

`main.dart`

```dart
Bloc.observer = CounterObserver();
...
home: BlocProvider<CounterBloc>(
  create: (context) => CounterBloc(),
  child: Home(observer: observer),
),
```

## Bonus

- A **−** button and a `decrement` event.
- The modern `on<CounterEvent>((event, emit) {...})` handler instead of the
  removed `mapEventToState`.

## Run and test

```bash
flutter pub get
flutter run
flutter test
```

8 tests: the bloc on its own (`bloc_test`: start at 0, increment, decrement),
the observer seeing create, transition and close, and the app (BlocProvider
and BlocBuilder in the tree, **+**, **−**, and the observer panel).
