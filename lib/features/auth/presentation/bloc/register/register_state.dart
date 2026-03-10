// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'register_bloc.dart';

// Represents the various states of the login process
enum RegisterStatus { initial, loading, registerFailure, registerSuccess }

class RegisterState extends Equatable {
  final RegisterStatus status;
  final String? errorMessage;

  const RegisterState({
    this.status = RegisterStatus.initial,
    this.errorMessage,
  });

  @override
  List<Object> get props => [];

  RegisterState copyWith({
    RegisterStatus? status,
    String? errorMessage,
  }) {
    return RegisterState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
