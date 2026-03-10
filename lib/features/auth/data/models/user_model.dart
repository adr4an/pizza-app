// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:pizza_app/features/auth/domain/entities/user.dart';

// data use in the app
class UserModel {
  String userId;
  String name;
  String email;
  bool hasActiveCart;

  UserModel({
    required this.userId,
    required this.name,
    required this.email,
    required this.hasActiveCart,
  });

  // Convert UserModel to JSON for saving to database
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'userId': userId,
      'name': name,
      'email': email,
      'hasActiveCart': hasActiveCart,
    };
  }

  // Create UserModel from JSON retrieved from database
  factory UserModel.fromJson(Map<String, dynamic> map) {
    return UserModel(
      userId: map['userId'] as String,
      name: map['name'] as String,
      email: map['email'] as String,
      hasActiveCart: map['hasActiveCart'] as bool,
    );
  }

  // Convert UserModel to UserEntity
  UserEntity toEntity() {
    return UserEntity(
      userId: userId,
      name: name,
      email: email,
      hasActiveCart: hasActiveCart, 
    );
  }

  // Create UserModel from UserEntity
  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      userId: entity.userId!,
      name: entity.name,
      email: entity.email,
      hasActiveCart: entity.hasActiveCart, 
    );
  }

  @override
  String toString() {
    return 'User Model: $name, $email, $hasActiveCart';
  }

  UserModel copyWith({
    String? userId,
    String? name,
    String? email,
    bool? hasActiveCart,
  }) {
    return UserModel(
      userId: userId ?? this.userId,
      name: name ?? this.name,
      email: email ?? this.email,
      hasActiveCart: hasActiveCart ?? this.hasActiveCart,
    );
  }
}
