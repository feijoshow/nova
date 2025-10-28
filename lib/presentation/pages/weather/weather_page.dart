import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/strings.dart';
import '../../blocs/weather_bloc/weather_bloc.dart';
import '../../blocs/weather_bloc/weather_event.dart';
import '../../blocs/weather_bloc/weather_state.dart';
import '../../widgets/weather/weather_card.dart';
import '../../widgets/weather/temperature_widget.dart';
import '../../widgets/common/loading_indicator.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  @override
  void initState() {
    super.initState();
    context.read<WeatherBloc>().add(const WeatherFetchRequested());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.weather),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<WeatherBloc>().add(const WeatherRefresh());
            },
          ),
        ],
      ),
      body: BlocBuilder<WeatherBloc, WeatherState>(
        builder: (context, state) {
          if (state is WeatherLoading) {
            return const Center(child: LoadingIndicator());
          } else if (state is WeatherLoaded) {
            return RefreshIndicator(
              onRefresh: () async {
                context.read<WeatherBloc>().add(const WeatherRefresh());
              },
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Current Weather Card
                    WeatherCard(weather: state.weather),
                    const SizedBox(height: 20),
                    
                    // Temperature Details
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Temperature Details',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 12),
                            TemperatureWidget(
                              temperature: state.weather.current.temperature,
                              feelsLike: state.weather.current.feelsLike,
                              min: state.weather.dailyForecast.isNotEmpty
                                  ? state.weather.dailyForecast.first.temperatureMin
                                  : null,
                              max: state.weather.dailyForecast.isNotEmpty
                                  ? state.weather.dailyForecast.first.temperatureMax
                                  : null,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    // Additional Weather Info
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Weather Conditions',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 12),
                            _buildWeatherInfoRow(
                              'Humidity',
                              '${state.weather.current.humidity.toStringAsFixed(1)}%',
                              Icons.water_drop,
                            ),
                            _buildWeatherInfoRow(
                              'Wind Speed',
                              '${state.weather.current.windSpeed.toStringAsFixed(1)} km/h',
                              Icons.air,
                            ),
                            _buildWeatherInfoRow(
                              'Pressure',
                              '${state.weather.current.pressure.toStringAsFixed(0)} hPa',
                              Icons.compress,
                            ),
                            _buildWeatherInfoRow(
                              'UV Index',
                              state.weather.current.uvIndex.toStringAsFixed(1),
                              Icons.wb_sunny,
                            ),
                            _buildWeatherInfoRow(
                              'Visibility',
                              '${state.weather.current.visibility.toStringAsFixed(1)} km',
                              Icons.visibility,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    // Sun Times
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Sun Times',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _buildSunTime(
                                  'Sunrise',
                                  state.weather.current.sunrise,
                                  Icons.wb_twilight,
                                ),
                                _buildSunTime(
                                  'Sunset',
                                  state.weather.current.sunset,
                                  Icons.wb_twilight,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                    // Weather Alerts
                    if (state.weather.hasAlerts) ...[
                      const SizedBox(height: 20),
                      Card(
                        color: AppColors.warning.withOpacity(0.1),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.warning,
                                    color: AppColors.warning,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Weather Alerts',
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      color: AppColors.warning,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              ...state.weather.alerts.map((alert) => Padding(
                                padding: const EdgeInsets.only(bottom: 8.0),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Icon(
                                      Icons.priority_high,
                                      size: 16,
                                      color: AppColors.warning,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        alert.title,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              )),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          } else if (state is WeatherError) {
            return _buildErrorState(state.message);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildWeatherInfoRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.primary,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(label),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSunTime(String label, DateTime time, IconData icon) {
    return Column(
      children: [
        Icon(
          icon,
          color: AppColors.primary,
          size: 32,
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            size: 64,
            color: AppColors.error,
          ),
          const SizedBox(height: 16),
          Text(
            'Failed to load weather',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey[500],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              context.read<WeatherBloc>().add(const WeatherRefresh());
            },
            icon: const Icon(Icons.refresh),
            label: const Text(AppStrings.retry),
          ),
        ],
      ),
    );
  }
}