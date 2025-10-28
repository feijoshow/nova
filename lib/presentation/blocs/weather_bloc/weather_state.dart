part of 'weather_bloc.dart';

abstract class WeatherState extends Equatable {
  const WeatherState();

  @override
  List<Object> get props => [];
}

class WeatherInitial extends WeatherState {
  const WeatherInitial();
}

class WeatherLoading extends WeatherState {
  const WeatherLoading();
}

class WeatherLoaded extends WeatherState {
  final WeatherEntity weather;

  const WeatherLoaded(this.weather);

  @override
  List<Object> get props => [weather];
}

class WeatherForecastLoaded extends WeatherState {
  final WeatherEntity forecast;

  const WeatherForecastLoaded(this.forecast);

  @override
  List<Object> get props => [forecast];
}

class WeatherAlertsLoaded extends WeatherState {
  final List<DailyForecastEntity> alerts;

  const WeatherAlertsLoaded(this.alerts);

  @override
  List<Object> get props => [alerts];
}

class WeatherError extends WeatherState {
  final String message;

  const WeatherError(this.message);

  @override
  List<Object> get props => [message];
}