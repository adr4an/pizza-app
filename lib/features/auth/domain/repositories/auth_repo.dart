import 'package:pizza_app/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Stream <UserEntity> get getUser;

  Future<void> signIn(String email, String password);

  Future<UserEntity> signUp(UserEntity user, String password);

  Future<void> setUserData(UserEntity user);

  Future<void> logOut();

  Future<void> forgetPW();

}