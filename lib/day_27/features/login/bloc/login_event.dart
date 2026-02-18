sealed class LoginEvent {
  const LoginEvent();
}

class EmailChanged extends LoginEvent {
  final String value;
  const EmailChanged(this.value);
}

class PasswordChanged extends LoginEvent {
  final String value;
  const PasswordChanged(this.value);
}

class Submitted extends LoginEvent {
  const Submitted();
}
