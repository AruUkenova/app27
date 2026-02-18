import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/data_loader_bloc.dart';
import '../bloc/data_loader_event.dart';

class IdleView extends StatelessWidget {
  const IdleView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () => context.read<DataLoaderBloc>().add(const LoadPressed()),
        child: const Text('Жүктеу'),
      ),
    );
  }
}
