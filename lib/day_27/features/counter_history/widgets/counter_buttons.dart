import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/counter_cubit.dart';

class CounterButtons extends StatelessWidget {
  const CounterButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CounterCubit>();
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(onPressed: cubit.decrement, child: const Text('-1')),
        const SizedBox(width: 12),
        ElevatedButton(onPressed: cubit.increment, child: const Text('+1')),
      ],
    );
  }
}
