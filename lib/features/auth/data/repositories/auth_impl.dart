import 'package:pizza_app/features/auth/data/datasources/remote/auth_service.dart';
import 'package:pizza_app/features/auth/domain/entities/user_entity.dart';
import 'package:pizza_app/features/auth/domain/repositories/auth_repo.dart';

class FirebaseAuthImpl implements AuthRepository {
  
  // Remote data source
  final AuthDBService _authService;

  FirebaseAuthImpl({required AuthDBService authService}) 
    : _authService = authService;

  @override
  Stream<UserEntity> get getUser => _authService.getUser;


  @override
  Future<void> signIn(String email, String password) {
    return _authService.signIn(email, password);
  }

  @override
  Future<UserEntity> signUp(UserEntity user, String password) {
    return _authService.signUp(user, password);
  }
  
  @override
  Future<void> setUserData(UserEntity user) {
    return _authService.setUserData(user);
  }

  @override
  Future<void> logOut() {
    return _authService.logOut();
  }

  @override
  Future<void> forgetPW() {
    return _authService.forgetPW();
  }
}