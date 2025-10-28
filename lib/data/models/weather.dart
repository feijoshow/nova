import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'weather.g.dart';

@JsonSerializable()
class Weather extends Equatable {
  final String id;
  final Map<String, dynamic> location;
  final DateTime timestamp;
  final CurrentWeather current;
  final List<HourlyForecast> hourlyForecast;
  final List<DailyForecast> dailyForecast;
  final Map<String, dynamic> alerts;

  const Weather({
    required this.id,
    required this.location,
    required this.timestamp,
    required this.current,
    this.hourlyForecast = const [],
    this.dailyForecast = const [],
    this.alerts = const {},
  });

  factory Weather.fromJson(Map<String, dynamic> json) => _$WeatherFromJson(json);
  Map<String, dynamic> toJson() => _$WeatherToJson(this);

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

@JsonSerializable()
class CurrentWeather extends Equatable {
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

  const CurrentWeather({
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
  });

  factory CurrentWeather.fromJson(Map<String, dynamic> json) => _$CurrentWeatherFromJson(json);
  Map<String, dynamic> toJson() => _$CurrentWeatherToJson(this);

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
      ];
}

@JsonSerializable()
class HourlyForecast extends Equatable {
  final DateTime timestamp;
  final double temperature;
  final double feelsLike;
  final double humidity;
  final double windSpeed;
  final String condition;
  final String icon;
  final double precipitationProbability;

  const HourlyForecast({
    required this.timestamp,
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.condition,
    required this.icon,
    required this.precipitationProbability,
  });

  factory HourlyForecast.fromJson(Map<String, dynamic> json) => _$HourlyForecastFromJson(json);
  Map<String, dynamic> toJson() => _$HourlyForecastToJson(this);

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
      ];
}

@JsonSerializable()
class DailyForecast extends Equatable {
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

  const DailyForecast({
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

  factory DailyForecast.fromJson(Map<String, dynamic> json) => _$DailyForecastFromJson(json);
  Map<String, dynamic> toJson() => _$DailyForecastToJson(this);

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