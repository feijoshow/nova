import 'package:dartz/dartz.dart';
import '../entities/weather_entity.dart';
import '../repositories/weather_repository.dart';
import '../../core/utils/helpers.dart';

class GetWeatherUseCase {
  final WeatherRepository _repository;

  GetWeatherUseCase(this._repository);

  Future<Either<String, WeatherEntity>> execute({bool forceRefresh = false}) async {
    try {
      // Check internet connection
      final hasInternet = await Helpers.checkInternetConnection();
      if (!hasInternet && !forceRefresh) {
        // Return cached data if available
        return await _repository.getCurrentWeather();
      }

      return await _repository.getCurrentWeather();
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, WeatherEntity>> getWeatherForecast() async {
    try {
      return await _repository.getWeatherForecast();
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, WeatherEntity>> getWeatherByLocation(
    double latitude,
    double longitude,
  ) async {
    try {
      return await _repository.getWeatherByLocation(latitude, longitude);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, List<DailyForecastEntity>>> getWeatherAlerts() async {
    try {
      return await _repository.getWeatherAlerts();
    } catch (e) {
      return Left(e.toString());
    }
  }
}