import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/login_bloc.dart';
import '../bloc/login_event.dart';
import '../bloc/login_state.dart';

class PasswordField extends StatelessWidget {
  const PasswordField({super.key});

  @override
  Widget build(BuildContext context) {
    final error = context.select((LoginBloc b) => b.state.passwordError);
    final isLoading = context.select((LoginBloc b) => b.state.status == LoginStatus.loading);

    return TextField(
      enabled: !isLoading,
      obscureText: true,
      decoration: InputDecoration(
        labelText: 'Пароль',
        border: const OutlineInputBorder(),
        errorText: error,
      ),
      onChanged: (v) => context.read<LoginBloc>().add(PasswordChanged(v)),
    );
  }
}
