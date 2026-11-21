import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Watches every bloc in the app and writes each change to the console.
///
/// It also keeps the latest changes in [log], so the app can show them on
/// screen while you tap.
class CounterObserver extends BlocObserver {
  /// The newest change first, at most [keep] of them.
  final ValueNotifier<List<String>> log = ValueNotifier(const []);
  final int keep;

  CounterObserver({this.keep = 6});

  void _write(String line) {
    debugPrint(line);
    log.value = [line, ...log.value].take(keep).toList();
  }

  @override
  void onCreate(BlocBase<dynamic> bloc) {
    super.onCreate(bloc);
    _write('onCreate: ${bloc.runtimeType} starts at ${bloc.state}');
  }

  @override
  void onTransition(
    Bloc<dynamic, dynamic> bloc,
    Transition<dynamic, dynamic> transition,
  ) {
    super.onTransition(bloc, transition);
    final event = transition.event;
    final name = event is Enum ? event.name : '$event';
    _write(
      'onTransition: $name, ${transition.currentState} → ${transition.nextState}',
    );
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    _write('onError: ${bloc.runtimeType} $error');
    super.onError(bloc, error, stackTrace);
  }

  @override
  void onClose(BlocBase<dynamic> bloc) {
    super.onClose(bloc);
    _write('onClose: ${bloc.runtimeType}');
  }
}
