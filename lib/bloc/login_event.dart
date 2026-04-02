part of 'login_bloc.dart';

@freezed
sealed class LoginEvent with _$LoginEvent {
    const factory LoginEvent.usernameChange(String username) = _UsernameChange;
  const factory LoginEvent.passwordChange(String password) = _PasswordChange;
    const factory LoginEvent.loginSubmit() = _LoginSubmitted;
}
