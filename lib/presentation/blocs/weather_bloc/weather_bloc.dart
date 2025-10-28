import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/weather_entity.dart';
import '../../../domain/usecases/get_weather_usecase.dart';

part 'weather_event.dart';
part 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final GetWeatherUseCase _getWeatherUseCase;

  WeatherBloc(this._getWeatherUseCase) : super(const WeatherInitial()) {
    on<WeatherFetchRequested>(_onWeatherFetchRequested);
    on<WeatherForecastRequested>(_onWeatherForecastRequested);
    on<WeatherByLocationRequested>(_onWeatherByLocationRequested);
    on<WeatherAlertsRequested>(_onWeatherAlertsRequested);
    on<WeatherRefresh>(_onWeatherRefresh);
  }

  Future<void> _onWeatherFetchRequested(
    WeatherFetchRequested event,
    Emitter<WeatherState> emit,
  ) async {
    emit(const WeatherLoading());
    final result = await _getWeatherUseCase.execute(forceRefresh: event.forceRefresh);
    
    result.fold(
      (failure) => emit(WeatherError(failure)),
      (weather) => emit(WeatherLoaded(weather)),
    );
  }

  Future<void> _onWeatherForecastRequested(
    WeatherForecastRequested event,
    Emitter<WeatherState> emit,
  ) async {
    emit(const WeatherLoading());
    final result = await _getWeatherUseCase.getWeatherForecast();
    
    result.fold(
      (failure) => emit(WeatherError(failure)),
      (weather) => emit(WeatherForecastLoaded(weather)),
    );
  }

  Future<void> _onWeatherByLocationRequested(
    WeatherByLocationRequested event,
    Emitter<WeatherState> emit,
  ) async {
    emit(const WeatherLoading());
    final result = await _getWeatherUseCase.getWeatherByLocation(
      event.latitude,
      event.longitude,
    );
    
    result.fold(
      (failure) => emit(WeatherError(failure)),
      (weather) => emit(WeatherLoaded(weather)),
    );
  }

  Future<void> _onWeatherAlertsRequested(
    WeatherAlertsRequested event,
    Emitter<WeatherState> emit,
  ) async {
    final result = await _getWeatherUseCase.getWeatherAlerts();
    
    result.fold(
      (failure) => emit(WeatherError(failure)),
      (alerts) => emit(WeatherAlertsLoaded(alerts)),
    );
  }

  Future<void> _onWeatherRefresh(
    WeatherRefresh event,
    Emitter<WeatherState> emit,
  ) async {
    add(const WeatherFetchRequested(forceRefresh: true));
  }
}