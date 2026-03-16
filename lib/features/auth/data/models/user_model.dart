import 'package:pizza_app/features/auth/domain/entities/user_entity.dart';

/* Serialize = convert object to a format that can be stored or transmitted
Deserialize = convert it back to a usable object */

class UserModel extends UserEntity {

  UserModel({
    required super.userId,
    required super.name,
    required super.email,
    required super.hasActiveCart,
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


  // Create UserModel from UserEntity
  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      userId: entity.userId!,
      name: entity.name,
      email: entity.email,
      hasActiveCart: entity.hasActiveCart, 
    );
  }

  // Convert UserModel to UserEntity for use in the app
  UserEntity toEntity() {
    return UserEntity(
      userId: userId,
      name: name,
      email: email,
      hasActiveCart: hasActiveCart, 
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
