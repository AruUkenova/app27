import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/login_bloc.dart';
import '../bloc/login_event.dart';
import '../bloc/login_state.dart';

class EmailField extends StatelessWidget {
  const EmailField({super.key});

  @override
  Widget build(BuildContext context) {
    final error = context.select((LoginBloc b) => b.state.emailError);
    final isLoading = context.select((LoginBloc b) => b.state.status == LoginStatus.loading);

    return TextField(
      enabled: !isLoading,
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        labelText: 'Email',
        border: const OutlineInputBorder(),
        errorText: error,
      ),
      onChanged: (v) => context.read<LoginBloc>().add(EmailChanged(v)),
    );
  }
}
