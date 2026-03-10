import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pizza_app/features/auth/domain/repositories/auth_repo.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository _authRepository;

  LoginBloc(this._authRepository)
      : super(const LoginState(status: LoginStatus.initial)) {
    on<LogInRequested>(_onLogInRequested);
    on<LogOutRequested>(_onLogOutRequested);
  }

  Future<void> _onLogInRequested(
      LogInRequested event, Emitter<LoginState> emit) async {
    // Loading state
    emit(state.copyWith(status: LoginStatus.loading));

    try {
      await _authRepository.signIn(event.email, event.password);

      emit(state.copyWith(
        status: LoginStatus.logInSuccess,
      ));
    } 
    
    catch (e) {
      emit(state.copyWith(
          status: LoginStatus.logInFailure, errorMessage: e.toString()
      ));
    }
  }

  Future<void> _onLogOutRequested(
      LogOutRequested event, 
      Emitter<LoginState> emit) async 
  {
    try {
      await _authRepository.logOut();
      emit(state.copyWith(
        status: LoginStatus.logOutSuccess
      ));
    } 
    
    catch (e) {
      emit(state.copyWith(
          status: LoginStatus.logOutFailure, errorMessage: e.toString()
      ));
    }
  }

}
