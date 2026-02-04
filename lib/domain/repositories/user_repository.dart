import 'package:cardholder/core/utils/result.dart';
import 'package:cardholder/domain/entities/user.dart';

abstract class UserRepository {
  Future<Result<User, Exception>> createUser(
    String id,
    String email,
    String name,
    String surname,
  );
}
