import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pizza_app/core/helper/log_helper.dart';
import 'package:pizza_app/features/auth/domain/entities/user_entity.dart';
import 'package:pizza_app/features/auth/domain/repositories/auth_repo.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository userRepo;
  late final StreamSubscription<UserEntity> _userSubscription;

  AuthBloc({required this.userRepo}) 
    : super(const AuthState(status: AuthStatus.unknown)) 
  {
    // send an event whenever the user data changes
    _userSubscription = userRepo.getUser.listen((user) {
      add(AuthUserChanged(user));
    });

    on<AuthUserChanged>((event, emit) {
      if (event.user != UserEntity.empty) {
        logger.i("User authenticated: ${event.user.email}");
        emit(state.copyWith(
          status: AuthStatus.authenticated, 
          user: event.user
        ));
      } 
      
      else {
        logger.i("User not authenticated");
        emit(state.copyWith (
          status: AuthStatus.unauthenticated,
          user: null
        ));
      }
    });

  }

  // avoid memory leaks by cancelling the subscription when the bloc is closed
  @override
  Future<void> close() {
    _userSubscription.cancel();
    return super.close();
  }

}
