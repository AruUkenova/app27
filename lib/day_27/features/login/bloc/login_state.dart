enum LoginStatus { idle, loading, success, error }

class LoginState {
  final String email;
  final String password;

  final String? emailError;
  final String? passwordError;

  final LoginStatus status;
  final String? errorMessage;

  const LoginState({
    required this.email,
    required this.password,
    required this.emailError,
    required this.passwordError,
    required this.status,
    required this.errorMessage,
  });

  factory LoginState.initial() => const LoginState(
        email: '',
        password: '',
        emailError: null,
        passwordError: null,
        status: LoginStatus.idle,
        errorMessage: null,
      );

  bool get isValid =>
      email.isNotEmpty &&
      password.isNotEmpty &&
      emailError == null &&
      passwordError == null;

  LoginState copyWith({
    String? email,
    String? password,
    String? emailError,
    String? passwordError,
    LoginStatus? status,
    String? errorMessage,
  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      emailError: emailError,
      passwordError: passwordError,
      status: status ?? this.status,
      errorMessage: errorMessage,
    );
  }
}
