import 'package:dartz/dartz.dart';
import '../../core/services/api_service.dart';
import '../../core/services/storage_service.dart';
import '../datasources/local/local_database.dart';
import '../datasources/remote/api_client.dart';
import '../models/farmer.dart';
import '../../domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final ApiService _apiService;
  final StorageService _storageService;
  final LocalDatabase _localDatabase;
  final ApiClient _apiClient;

  UserRepositoryImpl(
    this._apiService,
    this._storageService,
    this._localDatabase,
    this._apiClient,
  );

  @override
  Future<Either<String, Farmer>> login(String email, String password) async {
    try {
      final response = await _apiClient.login(email, password);
      final farmer = Farmer.fromJson(response['user']);
      final token = response['token'];

      // Save token and user data
      await _storageService.saveUserToken(token);
      await _storageService.saveUserProfile(farmer.toJson());
      await _localDatabase.saveFarmer(farmer);

      return Right(farmer);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Farmer>> register(
    String name,
    String email,
    String password,
    FarmInfo farmInfo,
  ) async {
    try {
      final response = await _apiClient.register(
        name,
        email,
        password,
        farmInfo.toJson(),
      );
      final farmer = Farmer.fromJson(response['user']);
      final token = response['token'];

      // Save token and user data
      await _storageService.saveUserToken(token);
      await _storageService.saveUserProfile(farmer.toJson());
      await _localDatabase.saveFarmer(farmer);

      return Right(farmer);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> logout() async {
    try {
      // Clear local storage
      await _storageService.remove('user_token');
      await _storageService.remove('user_profile');
      await _localDatabase.clearUserData();

      // Notify API about logout
      await _apiClient.logout();

      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Farmer>> getCurrentUser() async {
    try {
      // Try to get from local storage first
      final userProfile = _storageService.getUserProfile();
      if (userProfile != null) {
        return Right(Farmer.fromJson(userProfile));
      }

      // Fetch from API
      final response = await _apiClient.getCurrentUser();
      final farmer = Farmer.fromJson(response);

      // Save to local storage
      await _storageService.saveUserProfile(farmer.toJson());
      await _localDatabase.saveFarmer(farmer);

      return Right(farmer);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Farmer>> updateProfile(Farmer farmer) async {
    try {
      final response = await _apiClient.updateProfile(farmer.toJson());
      final updatedFarmer = Farmer.fromJson(response);

      // Update local storage
      await _storageService.saveUserProfile(updatedFarmer.toJson());
      await _localDatabase.updateFarmer(updatedFarmer);

      return Right(updatedFarmer);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> changePassword(
    String currentPassword,
    String newPassword,
  ) async {
    try {
      await _apiClient.changePassword(currentPassword, newPassword);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> forgotPassword(String email) async {
    try {
      await _apiClient.forgotPassword(email);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    final token = _storageService.getUserToken();
    return token != null && token.isNotEmpty;
  }

  @override
  Future<String?> getUserToken() async {
    return _storageService.getUserToken();
  }
}