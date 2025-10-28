import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/colors.dart';
import '../../../core/utils/extensions.dart';

class GrowthStageIndicator extends StatelessWidget {
  final String currentStage;
  final DateTime plantingDate;
  final bool compact;

  const GrowthStageIndicator({
    super.key,
    required this.currentStage,
    required this.plantingDate,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    const stages = AppConstants.cropGrowthStages;
    final currentIndex = stages.indexOf(currentStage);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!compact) ...[
          Text(
            'Growth Stage',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
        ],
        
        // Progress Bar
        Row(
          children: stages.asMap().entries.map((entry) {
            final index = entry.key;
            final stage = entry.value;
            final isCompleted = index < currentIndex;
            final isCurrent = index == currentIndex;
            
            return Expanded(
              child: Container(
                height: compact ? 4 : 6,
                margin: EdgeInsets.only(
                  right: index < stages.length - 1 ? 2 : 0,
                ),
                decoration: BoxDecoration(
                  color: isCompleted
                      ? AppColors.success
                      : isCurrent
                          ? AppColors.primary
                          : Colors.grey[300],
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            );
          }).toList(),
        ),
        
        if (!compact) ...[
          const SizedBox(height: 8),
          
          // Stage Labels
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: stages.map((stage) {
              final isCurrent = stage == currentStage;
              return Expanded(
                child: Text(
                  stage,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                    color: isCurrent ? AppColors.primary : Colors.grey[600],
                  ),
                ),
              );
            }).toList(),
          ),
          
          const SizedBox(height: 8),
          
          // Days Information
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Day ${DateTime.now().difference(plantingDate).inDays}',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              Text(
                _getEstimatedDays(currentStage),
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  String _getEstimatedDays(String stage) {
    // Estimated days for each stage (simplified)
    final Map<String, int> stageDays = {
      'Seedling': 14,
      'Vegetative': 35,
      'Flowering': 21,
      'Fruiting': 28,
      'Harvest': 0,
    };
    
    final days = stageDays[stage] ?? 0;
    return days > 0 ? '~$days days' : 'Ready';
  }
}