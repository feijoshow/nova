import 'package:dartz/dartz.dart';
import '../../core/services/api_service.dart';
import '../../core/services/location_service.dart';
import '../../core/services/storage_service.dart';
import '../datasources/local/local_database.dart';
import '../datasources/remote/api_client.dart';
import '../models/weather.dart';
import '../../domain/repositories/weather_repository.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final ApiService _apiService;
  final LocationService _locationService;
  final StorageService _storageService;
  final LocalDatabase _localDatabase;
  final ApiClient _apiClient;

  WeatherRepositoryImpl(
    this._apiService,
    this._locationService,
    this._storageService,
    this._localDatabase,
    this._apiClient,
  );

  @override
  Future<Either<String, Weather>> getCurrentWeather() async {
    try {
      // Get current location
      final position = await _locationService.getCurrentPosition();
      if (position == null) {
        return const Left('Could not get location');
      }

      // Check if we have cached weather data (less than 30 minutes old)
      final cachedWeather = await _getCachedWeather();
      if (cachedWeather != null &&
          DateTime.now().difference(cachedWeather.timestamp).inMinutes < 30) {
        return Right(cachedWeather);
      }

      // Fetch fresh weather data
      final weatherData = await _apiService.getCurrentWeather(
        position.latitude,
        position.longitude,
      );

      final weather = Weather.fromJson(weatherData);

      // Save to local database
      await _localDatabase.saveWeather(weather);

      // Cache weather data
      await _storageService.setJson('current_weather', weather.toJson());

      return Right(weather);
    } catch (e) {
      // Try to return cached data if available
      final cachedWeather = await _getCachedWeather();
      if (cachedWeather != null) {
        return Right(cachedWeather);
      }
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Weather>> getWeatherForecast() async {
    try {
      // Get current location
      final position = await _locationService.getCurrentPosition();
      if (position == null) {
        return const Left('Could not get location');
      }

      // Check if we have cached forecast data (less than 2 hours old)
      final cachedForecast = await _getCachedForecast();
      if (cachedForecast != null &&
          DateTime.now().difference(cachedForecast.timestamp).inHours < 2) {
        return Right(cachedForecast);
      }

      // Fetch fresh forecast data
      final forecastData = await _apiService.getWeatherForecast(
        position.latitude,
        position.longitude,
      );

      final weather = Weather.fromJson(forecastData);

      // Save to local database
      await _localDatabase.saveWeather(weather);

      // Cache forecast data
      await _storageService.setJson('weather_forecast', weather.toJson());

      return Right(weather);
    } catch (e) {
      // Try to return cached data if available
      final cachedForecast = await _getCachedForecast();
      if (cachedForecast != null) {
        return Right(cachedForecast);
      }
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Weather>> getWeatherByLocation(
    double latitude,
    double longitude,
  ) async {
    try {
      final weatherData = await _apiService.getCurrentWeather(latitude, longitude);
      final weather = Weather.fromJson(weatherData);

      // Save to local database
      await _localDatabase.saveWeather(weather);

      return Right(weather);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, List<DailyForecast>>> getWeatherAlerts() async {
    try {
      // Get current location
      final position = await _locationService.getCurrentPosition();
      if (position == null) {
        return const Left('Could not get location');
      }

      // Fetch weather alerts
      final alertsData = await _apiClient.getWeatherAlerts(
        position.latitude,
        position.longitude,
      );

      final alerts = (alertsData['alerts'] as List)
          .map((alertJson) => DailyForecast.fromJson(alertJson))
          .toList();

      return Right(alerts);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Weather?> _getCachedWeather() async {
    try {
      final weatherJson = _storageService.getJson('current_weather');
      if (weatherJson != null) {
        return Weather.fromJson(weatherJson);
      }
    } catch (e) {
      // Ignore cache errors
    }
    return null;
  }

  Future<Weather?> _getCachedForecast() async {
    try {
      final forecastJson = _storageService.getJson('weather_forecast');
      if (forecastJson != null) {
        return Weather.fromJson(forecastJson);
      }
    } catch (e) {
      // Ignore cache errors
    }
    return null;
  }
}