class CounterState {
  final int value;
  final List<String> history;

  const CounterState({required this.value, required this.history});

  factory CounterState.initial() => const CounterState(value: 0, history: []);

  CounterState copyWith({int? value, List<String>? history}) {
    return CounterState(
      value: value ?? this.value,
      history: history ?? this.history,
    );
  }
}
