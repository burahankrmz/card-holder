import 'package:cardholder/data/datasources/remote/firebase_auth_data_source.dart';
import 'package:cardholder/data/datasources/remote/user_data_source.dart';
import 'package:cardholder/data/repositories/auth_repository_impl.dart';
import 'package:cardholder/data/repositories/user_repository_impl.dart';
import 'package:cardholder/domain/repositories/auth_repository.dart';
import 'package:cardholder/domain/repositories/user_repository.dart';
import 'package:cardholder/domain/usecases/auth/sign_up_email.dart';
import 'package:get_it/get_it.dart';

final instance = GetIt.instance;

Future<void> initAppModule() async {
  //? Initializing auth repositories
  instance.registerLazySingleton<FirebaseAuthSource>(
    () => FirebaseAuthSourceImpl(),
  );
  instance.registerLazySingleton<UserDataSource>(() => UserDataSourceImpl());
  instance.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImp(
      firebaseAuthDataSource: instance<FirebaseAuthSource>(),
    ),
  );
  instance.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(userDataSource: instance<UserDataSource>()),
  );
  instance.registerLazySingleton<SignUpEmail>(
    () => SignUpEmail(
      authRepository: instance<AuthRepository>(),
      userRepository: instance<UserRepository>(),
    ),
  );
}
