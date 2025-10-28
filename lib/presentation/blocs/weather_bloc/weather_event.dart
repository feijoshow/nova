part of 'weather_bloc.dart';

abstract class WeatherEvent extends Equatable {
  const WeatherEvent();

  @override
  List<Object> get props => [];
}

class WeatherFetchRequested extends WeatherEvent {
  final bool forceRefresh;

  const WeatherFetchRequested({this.forceRefresh = false});

  @override
  List<Object> get props => [forceRefresh];
}

class WeatherForecastRequested extends WeatherEvent {
  const WeatherForecastRequested();
}

class WeatherByLocationRequested extends WeatherEvent {
  final double latitude;
  final double longitude;

  const WeatherByLocationRequested({
    required this.latitude,
    required this.longitude,
  });

  @override
  List<Object> get props => [latitude, longitude];
}

class WeatherAlertsRequested extends WeatherEvent {
  const WeatherAlertsRequested();
}

class WeatherRefresh extends WeatherEvent {
  const WeatherRefresh();
}