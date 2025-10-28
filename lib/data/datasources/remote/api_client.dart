import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import '../../../core/services/api_service.dart';
import '../../../core/constants/app_constants.dart';

class ApiClient {
  final ApiService _apiService;
  late final Dio _dio;

  ApiClient(this._apiService) {
    _dio = _apiService._dio;
  }

  // Authentication endpoints
  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await _dio.post('/auth/login', data: {
      'email': email,
      'password': password,
    });
    return response.data;
  }

  Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
    Map<String, dynamic> farmInfo,
  ) async {
    final response = await _dio.post('/auth/register', data: {
      'name': name,
      'email': email,
      'password': password,
      'farm_info': farmInfo,
    });
    return response.data;
  }

  Future<void> logout() async {
    await _dio.post('/auth/logout');
  }

  Future<Map<String, dynamic>> getCurrentUser() async {
    final response = await _dio.get('/auth/me');
    return response.data;
  }

  Future<Map<String, dynamic>> updateProfile(Map<String, dynamic> profileData) async {
    final response = await _dio.put('/auth/profile', data: profileData);
    return response.data;
  }

  Future<void> changePassword(String currentPassword, String newPassword) async {
    await _dio.post('/auth/change-password', data: {
      'current_password': currentPassword,
      'new_password': newPassword,
    });
  }

  Future<void> forgotPassword(String email) async {
    await _dio.post('/auth/forgot-password', data: {'email': email});
  }

  // Crop endpoints
  Future<Map<String, dynamic>> getCrops() async {
    final response = await _dio.get('/crops');
    return response.data;
  }

  Future<Map<String, dynamic>> getCropById(String id) async {
    final response = await _dio.get('/crops/$id');
    return response.data;
  }

  Future<Map<String, dynamic>> addCrop(Map<String, dynamic> cropData) async {
    final response = await _dio.post('/crops', data: cropData);
    return response.data;
  }

  Future<Map<String, dynamic>> updateCrop(String id, Map<String, dynamic> cropData) async {
    final response = await _dio.put('/crops/$id', data: cropData);
    return response.data;
  }

  Future<void> deleteCrop(String id) async {
    await _dio.delete('/crops/$id');
  }

  Future<Map<String, dynamic>> analyzeCrop(
    String cropId,
    String imagePath,
    Map<String, dynamic> additionalData,
  ) async {
    final fileName = imagePath.split('/').last;
    final formData = FormData.fromMap({
      'image': await MultipartFile.fromFile(imagePath, filename: fileName),
      'crop_id': cropId,
      'additional_data': jsonEncode(additionalData),
    });

    final response = await _dio.post('/crops/analyze', data: formData);
    return response.data;
  }

  Future<Map<String, dynamic>> getCropAnalyses(String cropId) async {
    final response = await _dio.get('/crops/$cropId/analyses');
    return response.data;
  }

  // Weather endpoints
  Future<Map<String, dynamic>> getCurrentWeather(double lat, double lon) async {
    final response = await _dio.get(
      AppConstants.weatherApiBaseUrl,
      queryParameters: {
        'lat': lat,
        'lon': lon,
        'appid': _dio.options.headers['X-Weather-API-Key'],
        'units': 'metric',
      },
    );
    return response.data;
  }

  Future<Map<String, dynamic>> getWeatherForecast(double lat, double lon) async {
    final response = await _dio.get(
      '${AppConstants.weatherApiBaseUrl}/forecast',
      queryParameters: {
        'lat': lat,
        'lon': lon,
        'appid': _dio.options.headers['X-Weather-API-Key'],
        'units': 'metric',
      },
    );
    return response.data;
  }

  Future<Map<String, dynamic>> getWeatherAlerts(double lat, double lon) async {
    final response = await _dio.get('/weather/alerts', queryParameters: {
      'lat': lat,
      'lon': lon,
    });
    return response.data;
  }

  // AI/ML endpoints
  Future<Map<String, dynamic>> getCropRecommendations(
    String cropType,
    Map<String, dynamic> conditions,
  ) async {
    final response = await _dio.post('/ai/recommendations', data: {
      'crop_type': cropType,
      'conditions': conditions,
    });
    return response.data;
  }

  Future<Map<String, dynamic>> detectDisease(File imageFile) async {
    final fileName = imageFile.path.split('/').last;
    final formData = FormData.fromMap({
      'image': await MultipartFile.fromFile(imageFile.path, filename: fileName),
    });

    final response = await _dio.post('/ai/detect-disease', data: formData);
    return response.data;
  }

  Future<Map<String, dynamic>> analyzeNutrients(File imageFile) async {
    final fileName = imageFile.path.split('/').last;
    final formData = FormData.fromMap({
      'image': await MultipartFile.fromFile(imageFile.path, filename: fileName),
    });

    final response = await _dio.post('/ai/analyze-nutrients', data: formData);
    return response.data;
  }

  Future<Map<String, dynamic>> predictGrowthStage(
    String cropType,
    DateTime plantingDate,
    Map<String, dynamic> conditions,
  ) async {
    final response = await _dio.post('/ai/predict-growth', data: {
      'crop_type': cropType,
      'planting_date': plantingDate.toIso8601String(),
      'conditions': conditions,
    });
    return response.data;
  }
}