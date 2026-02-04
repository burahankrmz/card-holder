import 'package:cardholder/data/models/user_dto.dart';
import 'package:cardholder/domain/entities/user.dart';

extension UserDtoToDomainMapper on UserDto {
  User toDomain() => User(id: id, email: email, name: name, surname: surname);
}

extension UserToDtoMapper on User {
  UserDto toDto() =>
      UserDto(id: id, email: email, name: name, surname: surname);
}
