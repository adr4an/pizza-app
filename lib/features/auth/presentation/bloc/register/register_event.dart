part of 'register_bloc.dart';

sealed class RegisterEvent extends Equatable {
  const RegisterEvent();

  @override
  List<Object> get props => [];
}

class RegisterRequest extends RegisterEvent {
  final UserEntity user;
  final String password;

  const RegisterRequest({
    required this.user,
    required this.password,
  });

  @override
  List<Object> get props => [user, password];
}
