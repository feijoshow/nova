import 'package:dartz/dartz.dart';
import '../entities/crop_entity.dart';
import '../entities/weather_entity.dart';

abstract class WeatherRepository {
  Future<Either<String, WeatherEntity>> getCurrentWeather();
  Future<Either<String, WeatherEntity>> getWeatherForecast();
  Future<Either<String, WeatherEntity>> getWeatherByLocation(
    double latitude,
    double longitude,
  );
  Future<Either<String, List<DailyForecastEntity>>> getWeatherAlerts();
  Future<Either<String, List<HourlyForecastEntity>>> getHourlyForecast();
  Future<Either<String, Map<String, dynamic>>> getWeatherInsights(
    WeatherEntity weather,
    List<CropEntity> crops,
  );
}