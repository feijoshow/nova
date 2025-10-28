import 'package:agrinova/domain/entities/crop_entity.dart' show LocationEntity;
import 'package:equatable/equatable.dart';

class WeatherEntity extends Equatable {
  final String id;
  final LocationEntity location;
  final DateTime timestamp;
  final CurrentWeatherEntity current;
  final List<HourlyForecastEntity> hourlyForecast;
  final List<DailyForecastEntity> dailyForecast;
  final List<WeatherAlertEntity> alerts;

  const WeatherEntity({
    required this.id,
    required this.location,
    required this.timestamp,
    required this.current,
    this.hourlyForecast = const [],
    this.dailyForecast = const [],
    this.alerts = const [],
  });

  bool get hasAlerts => alerts.isNotEmpty;
  bool get hasPrecipitation => current.precipitation > 0;

  @override
  List<Object?> get props => [
        id,
        location,
        timestamp,
        current,
        hourlyForecast,
        dailyForecast,
        alerts,
      ];
}

class CurrentWeatherEntity extends Equatable {
  final double temperature;
  final double feelsLike;
  final double humidity;
  final double pressure;
  final double windSpeed;
  final int windDirection;
  final double visibility;
  final double uvIndex;
  final String condition;
  final String description;
  final String icon;
  final DateTime sunrise;
  final DateTime sunset;
  final double precipitation;

  const CurrentWeatherEntity({
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.pressure,
    required this.windSpeed,
    required this.windDirection,
    required this.visibility,
    required this.uvIndex,
    required this.condition,
    required this.description,
    required this.icon,
    required this.sunrise,
    required this.sunset,
    this.precipitation = 0.0,
  });

  String get temperatureUnit => '°C';
  String get windSpeedUnit => 'km/h';
  String get pressureUnit => 'hPa';
  String get visibilityUnit => 'km';

  @override
  List<Object?> get props => [
        temperature,
        feelsLike,
        humidity,
        pressure,
        windSpeed,
        windDirection,
        visibility,
        uvIndex,
        condition,
        description,
        icon,
        sunrise,
        sunset,
        precipitation,
      ];
}

class HourlyForecastEntity extends Equatable {
  final DateTime timestamp;
  final double temperature;
  final double feelsLike;
  final double humidity;
  final double windSpeed;
  final String condition;
  final String icon;
  final double precipitationProbability;
  final double precipitationAmount;

  const HourlyForecastEntity({
    required this.timestamp,
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.condition,
    required this.icon,
    required this.precipitationProbability,
    this.precipitationAmount = 0.0,
  });

  @override
  List<Object?> get props => [
        timestamp,
        temperature,
        feelsLike,
        humidity,
        windSpeed,
        condition,
        icon,
        precipitationProbability,
        precipitationAmount,
      ];
}

class DailyForecastEntity extends Equatable {
  final DateTime date;
  final double temperatureMin;
  final double temperatureMax;
  final double humidity;
  final double windSpeed;
  final String condition;
  final String icon;
  final double precipitationProbability;
  final double precipitationAmount;
  final DateTime sunrise;
  final DateTime sunset;

  const DailyForecastEntity({
    required this.date,
    required this.temperatureMin,
    required this.temperatureMax,
    required this.humidity,
    required this.windSpeed,
    required this.condition,
    required this.icon,
    required this.precipitationProbability,
    required this.precipitationAmount,
    required this.sunrise,
    required this.sunset,
  });

  double get averageTemperature => (temperatureMin + temperatureMax) / 2;

  @override
  List<Object?> get props => [
        date,
        temperatureMin,
        temperatureMax,
        humidity,
        windSpeed,
        condition,
        icon,
        precipitationProbability,
        precipitationAmount,
        sunrise,
        sunset,
      ];
}

class WeatherAlertEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final String severity;
  final DateTime startTime;
  final DateTime endTime;
  final List<String> affectedAreas;

  const WeatherAlertEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.severity,
    required this.startTime,
    required this.endTime,
    this.affectedAreas = const [],
  });

  bool get isActive => DateTime.now().isAfter(startTime) && DateTime.now().isBefore(endTime);

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        severity,
        startTime,
        endTime,
        affectedAreas,
      ];
}