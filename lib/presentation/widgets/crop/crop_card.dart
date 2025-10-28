import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/utils/extensions.dart';
import '../../../domain/entities/crop_entity.dart';
import '../../widgets/crop/growth_stage_indicator.dart';

class CropCard extends StatelessWidget {
  final CropEntity crop;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const CropCard({
    super.key,
    required this.crop,
    this.onTap,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // Crop Image or Icon
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: crop.imageUrl != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              crop.imageUrl!,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(
                                  Icons.local_florist,
                                  color: AppColors.primary,
                                  size: 30,
                                );
                              },
                            ),
                          )
                        : const Icon(
                            Icons.local_florist,
                            color: AppColors.primary,
                            size: 30,
                          ),
                  ),
                  const SizedBox(width: 12),
                  
                  // Crop Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          crop.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          crop.type,
                          style: TextStyle(
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Planted ${crop.daysSincePlanting.formatDays()} ago',
                          style: TextStyle(
                            color: Colors.grey[500],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Health Indicator
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getHealthColor().withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _getHealthIcon(),
                          size: 16,
                          color: _getHealthColor(),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          crop.healthStatus,
                          style: TextStyle(
                            color: _getHealthColor(),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // Growth Stage
              GrowthStageIndicator(
                currentStage: crop.growthStage,
                plantingDate: crop.plantingDate,
                compact: true,
              ),
              
              // Action Buttons
              if (onEdit != null || onDelete != null) ...[
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (onEdit != null)
                      TextButton.icon(
                        onPressed: onEdit,
                        icon: const Icon(Icons.edit, size: 16),
                        label: const Text('Edit'),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                        ),
                      ),
                    if (onDelete != null)
                      TextButton.icon(
                        onPressed: onDelete,
                        icon: const Icon(Icons.delete, size: 16),
                        label: const Text('Delete'),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          foregroundColor: AppColors.error,
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Color _getHealthColor() {
    if (crop.healthScore >= 0.8) return AppColors.success;
    if (crop.healthScore >= 0.5) return AppColors.warning;
    return AppColors.error;
  }

  IconData _getHealthIcon() {
    if (crop.healthScore >= 0.8) return Icons.check_circle;
    if (crop.healthScore >= 0.5) return Icons.warning;
    return Icons.error;
  }
}