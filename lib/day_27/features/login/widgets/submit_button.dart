import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/login_bloc.dart';
import '../bloc/login_event.dart';
import '../bloc/login_state.dart';

class SubmitButton extends StatelessWidget {
  const SubmitButton({super.key});

  @override
  Widget build(BuildContext context) {
    final status = context.select((LoginBloc b) => b.state.status);
    final isValid = context.select((LoginBloc b) => b.state.isValid);

    if (status == LoginStatus.loading) {
      return const SizedBox(height: 48, child: Center(child: CircularProgressIndicator()));
    }

    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: isValid ? () => context.read<LoginBloc>().add(const Submitted()) : null,
        child: const Text('Кіру'),
      ),
    );
  }
}
