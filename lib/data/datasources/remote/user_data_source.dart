import 'package:cardholder/data/models/user_dto.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract class UserDataSource {
  Future<UserDto> createUser(
    String id,
    String email,
    String name,
    String surname,
  );
}

class UserDataSourceImpl implements UserDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<UserDto> createUser(
    String id,
    String email,
    String name,
    String surname,
  ) async {
    try {
      final userDocRef = _firestore.collection("Users").doc(id);

      await userDocRef.set({"email": email, "name": name, "surname": surname});
      return UserDto(id: id, email: email, name: name, surname: surname);
    } on FirebaseException catch (e) {
      throw Exception("Custom Exception $e");
    }
  }
}
