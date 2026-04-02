import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'login_event.dart';
part 'login_state.dart';
part 'login_bloc.freezed.dart';

@singleton
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(const LoginState()) {
    on<_UsernameChange>((event, emit) async {
      emit(state.copyWith(username: event.username, errorMessage: null));
    });
    on<_PasswordChange>((event, emit) async {
      emit(state.copyWith(password: event.password, errorMessage: null));
    });
    on<_LoginSubmitted>((event, emit) async {
      emit(state.copyWith(isLoading: true, isSuccess: false, errorMessage: null));

      final isOke = _localAccounts.any(
        (account) =>
            account.username == state.username &&
            account.password == state.password,
      );
      if (isOke) {
        emit(
          state.copyWith(isSuccess: true, isLoading: false, errorMessage: null),
        );
      } else {
        emit(
          state.copyWith(
            isSuccess: false,
            isLoading: false,
            errorMessage: 'Sai tk hoặc mk',
          ),
        );
      }
    });
  }
  final List<_LocalAccount> _localAccounts = const [
    _LocalAccount(username: 'admin', password: '123456'),
    _LocalAccount(username: 'user1', password: '111111'),
    _LocalAccount(username: 'guest', password: 'guest123'),
  ];
}

class _LocalAccount {
  final String username;
  final String password;

  const _LocalAccount({required this.username, required this.password});
}
