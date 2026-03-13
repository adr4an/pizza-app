import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:pizza_app/core/helper/log_helper.dart';
import 'package:pizza_app/features/auth/data/models/user_model.dart';
import 'package:pizza_app/features/auth/domain/entities/user_entity.dart';
import 'package:rxdart/rxdart.dart';

class AuthDBService {
  final FirebaseAuth _firebaseAuth;
  final userDocs = FirebaseFirestore.instance.collection('users');
  
  AuthDBService({required FirebaseAuth firebaseAuth}) 
    : _firebaseAuth = firebaseAuth;

  Stream<UserEntity> get getUser {

    return _firebaseAuth.authStateChanges().flatMap((user) async*
    {
      if (user == null) {
        yield UserEntity.empty;
      } 

      else {
          // load the document
          final doc = await userDocs
            .doc(user.uid)
            .get();

          // make sure the document actually exists
          if (!doc.exists || doc.data() == null) {
            logger.d("User document not found or empty for uid: ${user.uid}");
            yield UserEntity.empty;
          } 
          
          else {
            yield UserModel
            .fromJson(doc.data()!);
          }
      }
    });
  }

  Future<void> signIn(String email, String password) {
    try {
      return _firebaseAuth.signInWithEmailAndPassword(
        email: email, 
        password: password
      );
    } 

    catch (e) {
      logger.e("Error signing in: $e");
      rethrow;
    }
  }

  Future<UserEntity> signUp(UserEntity user, String password) async {
    try {
      UserCredential register = await _firebaseAuth.createUserWithEmailAndPassword(
        email: user.email, 
        password: password
      );

      // assign unique userId from Firebase to the user data
      final updatedUser = UserModel.fromEntity(user)
        .copyWith(userId: register.user!.uid);

      // Save the user data to the database
      await setUserData(updatedUser);

      return updatedUser;
    }

    catch (e) {
      logger.e("Error signing up: $e");
      rethrow;
    }
  }

  Future<void> setUserData(UserEntity user) async {
    try {
      await userDocs
        .doc(user.userId)
        .set(UserModel.fromEntity(user)
        .toJson());
    }

    catch (e) {
      logger.e("Error setting user data: $e");
      rethrow;
    }
  }

  Future<void> logOut() {
    try {
      return _firebaseAuth.signOut();
    } 

    catch (e) {
      logger.e("Error signing out: $e");
      rethrow;
    }
  }

  Future<void> forgetPW() {
    throw UnimplementedError();
  }

}