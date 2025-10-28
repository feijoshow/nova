import 'package:dartz/dartz.dart';
import '../entities/user_entity.dart';

abstract class UserRepository {
  Future<Either<String, UserEntity>> login(String email, String password);
  Future<Either<String, UserEntity>> register(
    String name,
    String email,
    String password,
    FarmInfoEntity farmInfo,
  );
  Future<Either<String, void>> logout();
  Future<Either<String, UserEntity>> getCurrentUser();
  Future<Either<String, UserEntity>> updateProfile(UserEntity user);
  Future<Either<String, void>> changePassword(
    String currentPassword,
    String newPassword,
  );
  Future<Either<String, void>> forgotPassword(String email);
  Future<bool> isLoggedIn();
  Future<String?> getUserToken();
}