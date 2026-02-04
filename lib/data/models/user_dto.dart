class UserDto {
  final String id;
  final String email;
  final String name;
  final String surname;

  const UserDto({
    required this.id,
    required this.email,
    required this.name,
    required this.surname
  });

  UserDto fromFirestore(String id, Map<String, dynamic> data) {
    return UserDto(id: id, email: email, name: name, surname: surname);
  }
}