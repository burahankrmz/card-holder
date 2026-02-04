import 'package:cardholder/core/utils/result.dart';
import 'package:cardholder/data/datasources/remote/firebase_auth_data_source.dart';
import 'package:cardholder/domain/repositories/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepositoryImp implements AuthRepository {
  final FirebaseAuthSource firebaseAuthDataSource;
  const AuthRepositoryImp({required this.firebaseAuthDataSource});

  @override
  Future<Result<UserCredential, Exception>> signUpWithEmail(
    String email,
    String password,
  ) async {
    try {
      final crendetial = await firebaseAuthDataSource.signUpWithEmail(
        email,
        password,
      );
      return Success(crendetial);
    } catch (e) {
      return Failure(Exception(e.toString()));
    }
  }

  @override
  Future<Result<void, Exception>> signOut() async {
    try {
      await firebaseAuthDataSource.signOut();
      return Success(null);
    } catch (e) {
      return Failure(Exception(e.toString()));
    }
  }
}
