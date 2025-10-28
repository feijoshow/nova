import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';

class TemperatureWidget extends StatelessWidget {
  final double temperature;
  final double feelsLike;
  final double? min;
  final double? max;

  const TemperatureWidget({
    super.key,
    required this.temperature,
    required this.feelsLike,
    this.min,
    this.max,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Current Temperature
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.thermostat,
              color: AppColors.primary,
              size: 32,
            ),
            const SizedBox(width: 8),
            Text(
              '${temperature.toStringAsFixed(1)}°C',
              style: const TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 8),
        
        // Feels Like
        Text(
          'Feels like ${feelsLike.toStringAsFixed(1)}°C',
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 16,
          ),
        ),
        
        // Min/Max Temperature
        if (min != null && max != null) ...[
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildTempItem('Min', min!, Icons.arrow_downward),
              _buildTempItem('Max', max!, Icons.arrow_upward),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildTempItem(String label, double temperature, IconData icon) {
    return Column(
      children: [
        Icon(
          icon,
          color: AppColors.primary,
          size: 20,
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
          '${temperature.toStringAsFixed(1)}°',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}