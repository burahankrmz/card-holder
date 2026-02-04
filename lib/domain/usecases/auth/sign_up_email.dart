import 'package:cardholder/core/utils/result.dart';
import 'package:cardholder/domain/entities/user.dart';
import 'package:cardholder/domain/repositories/auth_repository.dart';
import 'package:cardholder/domain/repositories/user_repository.dart';

class SignUpEmailParams {
  final String email;
  final String password;

  const SignUpEmailParams({required this.email, required this.password});
}

class SignUpEmail {
  final AuthRepository authRepository;
  final UserRepository userRepository;
  const SignUpEmail({
    required this.authRepository,
    required this.userRepository,
  });

  Future<Result<User, Exception>> call(SignUpEmailParams params) async {
    try {
      final signUpResult = await authRepository.signUpWithEmail(
        params.email,
        params.password,
      );

      switch (signUpResult) {
        case Success(:final value):
          final fbUser = value.user;
          if (fbUser == null) {
            return Failure(Exception("User olusturulamadi"));
          }

          return userRepository.createUser(
            fbUser.uid,
            params.email,
            "Bugrahan",
            "Kirmizi",
          );

        case Failure(:final exception):
          return Failure(exception);
      }
    } catch (e) {
      return Failure(Exception(e.toString()));
    }
  }
}
