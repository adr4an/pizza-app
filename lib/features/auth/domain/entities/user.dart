// data use in the database
class UserEntity {
  String? userId;
  String name;
  String email;
  bool hasActiveCart;

  UserEntity({
    required this.userId,
    required this.name,
    required this.email,
    required this.hasActiveCart,
  });

  // Represents 
  static final empty = UserEntity(
		userId: '', 
		email: '', 
		name: '',
    hasActiveCart: false,
	);
  


}
