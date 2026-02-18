import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/data_loader_bloc.dart';
import '../bloc/data_loader_event.dart';

class SuccessView extends StatelessWidget {
  final List<String> items;
  const SuccessView({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Деректер бос'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => context.read<DataLoaderBloc>().add(const RetryPressed()),
              child: const Text('Қайта көру'),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            itemCount: items.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (_, i) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(items[i]),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            onPressed: () => context.read<DataLoaderBloc>().add(const RetryPressed()),
            child: const Text('Обновить'),
          ),
        ),
      ],
    );
  }
}
