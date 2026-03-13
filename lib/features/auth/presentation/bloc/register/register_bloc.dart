import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pizza_app/features/auth/domain/entities/user_entity.dart';
import 'package:pizza_app/features/auth/domain/repositories/auth_repo.dart';

part 'register_event.dart';
part 'register_state.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final AuthRepository _authRepository;

  RegisterBloc(this._authRepository)
    : super(const RegisterState(status: RegisterStatus.initial)) {
      on <RegisterRequest>(_onRegisterRequested);
  }

  Future<void> _onRegisterRequested(
    RegisterRequest event, 
    Emitter<RegisterState> emit 
  ) async { 
    // Loading State
    emit(state.copyWith(
      status: RegisterStatus.loading
    ));

  try {
      await _authRepository.signUp(event.user, event.password); 

      emit(state.copyWith(status: RegisterStatus.registerSuccess));
    } 

    catch (e) {
      emit(state.copyWith(status: RegisterStatus.registerFailure));
    }
  
  }

}
