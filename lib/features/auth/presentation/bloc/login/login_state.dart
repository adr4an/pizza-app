part of 'login_bloc.dart';

// Represents the various states of the login process
enum LoginStatus { 
  initial, 
  loading, 
  logInSuccess, 
  logInFailure, 
  logOutSuccess, 
  logOutFailure 
}

class LoginState extends Equatable {
  final LoginStatus status;
  final String? errorMessage;

  const LoginState({
    this.status = LoginStatus.initial,
    this.errorMessage,
  });

  @override
  List<Object> get props => [status, errorMessage ?? ''];

  LoginState copyWith({
    LoginStatus? status,
    String? errorMessage,
  }) {
    return LoginState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
