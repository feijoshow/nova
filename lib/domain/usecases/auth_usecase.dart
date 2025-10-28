import 'package:dartz/dartz.dart';
import '../entities/user_entity.dart';
import '../repositories/user_repository.dart';
import '../../core/utils/validators.dart';

class AuthUseCase {
  final UserRepository _repository;

  AuthUseCase(this._repository);

  Future<Either<String, UserEntity>> login(String email, String password) async {
    try {
      // Validate input
      final emailError = Validators.validateEmail(email);
      if (emailError != null) {
        return Left(emailError);
      }

      final passwordError = Validators.validatePassword(password);
      if (passwordError != null) {
        return Left(passwordError);
      }

      return await _repository.login(email, password);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, UserEntity>> register(
    String name,
    String email,
    String password,
    FarmInfoEntity farmInfo,
  ) async {
    try {
      // Validate input
      if (name.isEmpty) {
        return const Left('Name is required');
      }

      final emailError = Validators.validateEmail(email);
      if (emailError != null) {
        return Left(emailError);
      }

      final passwordError = Validators.validatePassword(password);
      if (passwordError != null) {
        return Left(passwordError);
      }

      final farmError = _validateFarmInfo(farmInfo);
      if (farmError != null) {
        return Left(farmError);
      }

      return await _repository.register(name, email, password, farmInfo);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, void>> logout() async {
    try {
      return await _repository.logout();
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, UserEntity>> getCurrentUser() async {
    try {
      return await _repository.getCurrentUser();
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, UserEntity>> updateProfile(UserEntity user) async {
    try {
      // Validate user data
      if (user.name.isEmpty) {
        return const Left('Name is required');
      }

      final emailError = Validators.validateEmail(user.email);
      if (emailError != null) {
        return Left(emailError);
      }

      final farmError = _validateFarmInfo(user.farmInfo);
      if (farmError != null) {
        return Left(farmError);
      }

      return await _repository.updateProfile(user);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, void>> changePassword(
    String currentPassword,
    String newPassword,
  ) async {
    try {
      // Validate passwords
      if (currentPassword.isEmpty) {
        return const Left('Current password is required');
      }

      final newPasswordError = Validators.validatePassword(newPassword);
      if (newPasswordError != null) {
        return Left(newPasswordError);
      }

      if (currentPassword == newPassword) {
        return const Left('New password must be different from current password');
      }

      return await _repository.changePassword(currentPassword, newPassword);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, void>> forgotPassword(String email) async {
    try {
      // Validate email
      final emailError = Validators.validateEmail(email);
      if (emailError != null) {
        return Left(emailError);
      }

      return await _repository.forgotPassword(email);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<bool> isLoggedIn() async {
    try {
      return await _repository.isLoggedIn();
    } catch (e) {
      return false;
    }
  }

  Future<String?> getUserToken() async {
    try {
      return await _repository.getUserToken();
    } catch (e) {
      return null;
    }
  }

  String? _validateFarmInfo(FarmInfoEntity farmInfo) {
    if (farmInfo.name.isEmpty) {
      return 'Farm name is required';
    }

    if (farmInfo.size <= 0) {
      return 'Farm size must be greater than 0';
    }

    if (farmInfo.soilType.isEmpty) {
      return 'Soil type is required';
    }

    if (farmInfo.irrigationSystem.isEmpty) {
      return 'Irrigation system is required';
    }

    return null;
  }
}