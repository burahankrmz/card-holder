class User {
  final String id;
  final String email;
  final String name;
  final String surname;
  User({
    required this.id,
    required this.email,
    required this.name,
    required this.surname,
  });

  String get fullName => "$name $surname";
}
