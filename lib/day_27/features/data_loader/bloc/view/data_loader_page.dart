import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data_loader_bloc.dart';
import '../data_loader_event.dart';
import '../data_loader_state.dart';

import '../../widgets/error_view.dart';
import '../../widgets/idle_view.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/success_view.dart';


class DataLoaderPage extends StatelessWidget {
  const DataLoaderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DataLoaderBloc()..add(const LoadPressed()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Loading / Success / Error')),
        body: const Padding(
          padding: EdgeInsets.all(16),
          child: _Body(),
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DataLoaderBloc, DataLoaderState>(
      builder: (context, state) {
        return switch (state) {
          DataInitial() => const IdleView(),
          DataLoading() => const LoadingView(),
          DataSuccess(:final items) => SuccessView(items: items),
          DataError(:final message) => ErrorView(message: message),
        };
      },
    );
  }
}
