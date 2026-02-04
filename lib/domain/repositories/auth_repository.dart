import 'package:cardholder/core/utils/result.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthRepository {
  Future<Result<UserCredential, Exception>> signUpWithEmail(
    String email,
    String password,
  );
  Future<Result<void, Exception>> signOut();
}
