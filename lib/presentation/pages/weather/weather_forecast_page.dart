import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/strings.dart';
import '../../../core/utils/extensions.dart';
import '../../blocs/weather_bloc/weather_bloc.dart';
import '../../blocs/weather_bloc/weather_event.dart';
import '../../blocs/weather_bloc/weather_state.dart';
import '../../widgets/common/loading_indicator.dart';

class WeatherForecastPage extends StatefulWidget {
  const WeatherForecastPage({super.key});

  @override
  State<WeatherForecastPage> createState() => _WeatherForecastPageState();
}

class _WeatherForecastPageState extends State<WeatherForecastPage>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    context.read<WeatherBloc>().add(const WeatherForecastRequested());
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.weatherForecast),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Hourly'),
            Tab(text: 'Daily'),
          ],
        ),
      ),
      body: BlocBuilder<WeatherBloc, WeatherState>(
        builder: (context, state) {
          if (state is WeatherLoading) {
            return const Center(child: LoadingIndicator());
          } else if (state is WeatherForecastLoaded) {
            return TabBarView(
              controller: _tabController,
              children: [
                _buildHourlyForecast(state.forecast.hourlyForecast),
                _buildDailyForecast(state.forecast.dailyForecast),
              ],
            );
          } else if (state is WeatherError) {
            return _buildErrorState(state.message);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildHourlyForecast(List<HourlyForecastEntity> hourlyForecast) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<WeatherBloc>().add(const WeatherForecastRequested());
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: hourlyForecast.length,
        itemBuilder: (context, index) {
          final forecast = hourlyForecast[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 4.0),
            child: ListTile(
              leading: Image.network(
                'https://openweathermap.org/img/wn/${forecast.icon}@2x.png',
                width: 48,
                height: 48,
              ),
              title: Text(
                _formatHour(forecast.timestamp),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(forecast.condition),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${forecast.temperature.toStringAsFixed(1)}°',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (forecast.precipitationProbability > 0)
                    Text(
                      '${forecast.precipitationProbability.toStringAsFixed(0)}%',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.info,
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDailyForecast(List<DailyForecastEntity> dailyForecast) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<WeatherBloc>().add(const WeatherForecastRequested());
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: dailyForecast.length,
        itemBuilder: (context, index) {
          final forecast = dailyForecast[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 4.0),
            child: ExpansionTile(
              leading: Image.network(
                'https://openweathermap.org/img/wn/${forecast.icon}@2x.png',
                width: 48,
                height: 48,
              ),
              title: Text(
                _formatDay(forecast.date),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(forecast.condition),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${forecast.temperatureMax.toStringAsFixed(1)}°',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${forecast.temperatureMin.toStringAsFixed(1)}°',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildDetailItem(
                            'Humidity',
                            '${forecast.humidity.toStringAsFixed(0)}%',
                            Icons.water_drop,
                          ),
                          _buildDetailItem(
                            'Wind',
                            '${forecast.windSpeed.toStringAsFixed(1)} km/h',
                            Icons.air,
                          ),
                          _buildDetailItem(
                            'Precipitation',
                            '${forecast.precipitationAmount.toStringAsFixed(1)} mm',
                            Icons.grain,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildSunTime(
                            'Sunrise',
                            forecast.sunrise,
                            Icons.wb_twilight,
                          ),
                          _buildSunTime(
                            'Sunset',
                            forecast.sunset,
                            Icons.wb_twilight,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDetailItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(
          icon,
          color: AppColors.primary,
          size: 24,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildSunTime(String label, DateTime time, IconData icon) {
    return Column(
      children: [
        Icon(
          icon,
          color: AppColors.primary,
          size: 24,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}',
          style: const TextStyle(
            fontWeight: FontWeight.w500,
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
            'Failed to load forecast',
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
              context.read<WeatherBloc>().add(const WeatherForecastRequested());
            },
            icon: const Icon(Icons.refresh),
            label: const Text(AppStrings.retry),
          ),
        ],
      ),
    );
  }

  String _formatHour(DateTime dateTime) {
    final hour = dateTime.hour;
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : hour == 0 ? 12 : hour;
    return '$displayHour:00 $period';
  }

  String _formatDay(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final forecastDay = DateTime(dateTime.year, dateTime.month, dateTime.day);
    
    if (forecastDay.isAtSameMomentAs(today)) {
      return 'Today';
    } else if (forecastDay.isAtSameMomentAs(today.add(const Duration(days: 1)))) {
      return 'Tomorrow';
    } else {
      return dateTime.formatAsReadableDate();
    }
  }
}