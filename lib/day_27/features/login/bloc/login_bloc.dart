import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginState.initial()) {
    on<EmailChanged>((event, emit) {
      final err = _validateEmail(event.value);
      emit(state.copyWith(
        email: event.value,
        emailError: err,
        status: LoginStatus.idle,
        errorMessage: null,
      ));
    });

    on<PasswordChanged>((event, emit) {
      final err = _validatePassword(event.value);
      emit(state.copyWith(
        password: event.value,
        passwordError: err,
        status: LoginStatus.idle,
        errorMessage: null,
      ));
    });

    on<Submitted>((event, emit) async {
      final emailErr = _validateEmail(state.email);
      final passErr = _validatePassword(state.password);

      emit(state.copyWith(
        emailError: emailErr,
        passwordError: passErr,
        errorMessage: null,
      ));

      if (!(state.copyWith(emailError: emailErr, passwordError: passErr).isValid)) return;

      emit(state.copyWith(status: LoginStatus.loading, errorMessage: null));
      await Future.delayed(const Duration(seconds: 1));

      // ТЕСТ үшін: дұрыс логин
      final ok = state.email.toLowerCase() == 'test@mail.com' && state.password == '123456';

      if (ok) {
        emit(state.copyWith(status: LoginStatus.success));
      } else {
        emit(state.copyWith(
          status: LoginStatus.error,
          errorMessage: 'Email немесе пароль қате',
        ));
      }
    });
  }

  String? _validateEmail(String v) {
    if (v.isEmpty) return 'Email енгізіңіз';
    final ok = RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(v);
    return ok ? null : 'Email дұрыс емес';
  }

  String? _validatePassword(String v) {
    if (v.isEmpty) return 'Пароль енгізіңіз';
    if (v.length < 6) return 'Кемі 6 символ';
    return null;
  }
}
