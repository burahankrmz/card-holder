import 'package:cardholder/core/utils/result.dart';
import 'package:cardholder/data/datasources/remote/user_data_source.dart';
import 'package:cardholder/data/mappers/user_mapper.dart';
import 'package:cardholder/domain/entities/user.dart';
import 'package:cardholder/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final UserDataSource userDataSource;
  const UserRepositoryImpl({required this.userDataSource});

  @override
  Future<Result<User, Exception>> createUser(
    String id,
    String email,
    String name,
    String surname,
  ) async {
    try {
      final userDto = await userDataSource.createUser(id, email, name, surname);
      return Success(userDto.toDomain());
    } catch (e) {
      return Failure(Exception(e.toString()));
    }
  }
}
