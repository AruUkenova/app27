import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter_state.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(CounterState.initial());

  void increment() => _apply(delta: 1, label: 'Increment +1');
  void decrement() => _apply(delta: -1, label: 'Decrement -1');

  void reset() => emit(CounterState.initial());

  void _apply({required int delta, required String label}) {
    final newValue = state.value + delta;

    final newHistory = [
      '${DateTime.now().toIso8601String()} — $label (value: $newValue)',
      ...state.history,
    ];

    final limited = newHistory.length > 10 ? newHistory.take(10).toList() : newHistory;

    emit(state.copyWith(value: newValue, history: limited));
  }
}
