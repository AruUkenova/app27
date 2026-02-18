import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/counter_cubit.dart';
import '../widgets/counter_buttons.dart';
import '../widgets/counter_value.dart';
import '../widgets/history_list.dart';
import '../widgets/reset_button.dart';

class CounterHistoryPage extends StatelessWidget {
  const CounterHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterCubit(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Cubit Counter + History'),
          actions: const [ResetButton()],
        ),
        body: const Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              CounterValue(),
              SizedBox(height: 12),
              CounterButtons(),
              SizedBox(height: 16),
              Expanded(child: HistoryList()),
            ],
          ),
        ),
      ),
    );
  }
}
