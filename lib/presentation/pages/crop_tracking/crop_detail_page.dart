import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/strings.dart';
import '../../../core/utils/helpers.dart';
import '../../../domain/entities/crop_entity.dart';
import '../../blocs/crop_bloc/crop_bloc.dart';
import '../../blocs/crop_bloc/crop_event.dart';
import '../../blocs/crop_bloc/crop_state.dart';
import '../../widgets/crop/growth_stage_indicator.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/loading_indicator.dart';

class CropDetailPage extends StatefulWidget {
  final CropEntity crop;

  const CropDetailPage({super.key, required this.crop});

  @override
  State<CropDetailPage> createState() => _CropDetailPageState();
}

class _CropDetailPageState extends State<CropDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.crop.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.of(context).pushNamed(
                '/edit-crop',
                arguments: widget.crop,
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Crop Image
            if (widget.crop.imageUrl != null)
              Card(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.file(
                    File(widget.crop.imageUrl!),
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            const SizedBox(height: 16),
            
            // Basic Information
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Basic Information',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    _buildInfoRow('Crop Type', widget.crop.type),
                    _buildInfoRow('Planting Date', widget.crop.plantingDate.formatAsReadableDate()),
                    if (widget.crop.expectedHarvestDate != null)
                      _buildInfoRow(
                        'Expected Harvest',
                        widget.crop.expectedHarvestDate!.formatAsReadableDate(),
                      ),
                    _buildInfoRow('Days Since Planting', widget.crop.daysSincePlanting.formatDays()),
                    if (widget.crop.daysUntilHarvest != null)
                      _buildInfoRow(
                        'Days Until Harvest',
                        widget.crop.daysUntilHarvest!.formatDays(),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // Health Status
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Health Status',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(
                          _getHealthIcon(),
                          color: _getHealthColor(),
                          size: 32,
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.crop.healthStatus,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: _getHealthColor(),
                              ),
                            ),
                            Text(
                              'Health Score: ${(widget.crop.healthScore * 100).toInt()}%',
                              style: TextStyle(
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: widget.crop.healthScore,
                      backgroundColor: Colors.grey[300],
                      valueColor: AlwaysStoppedAnimation<Color>(_getHealthColor()),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // Growth Stage
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Growth Stage',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    GrowthStageIndicator(
                      currentStage: widget.crop.growthStage,
                      plantingDate: widget.crop.plantingDate,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // Latest Analysis
            if (widget.crop.latestAnalysis != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Latest Analysis',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 12),
                      _buildAnalysisSection(widget.crop.latestAnalysis!),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 24),
            
            // Analyze Button
            BlocBuilder<CropBloc, CropState>(
              builder: (context, state) {
                if (state is CropAnalysisLoading) {
                  return const Center(child: LoadingIndicator());
                }
                return AppButton(
                  text: AppStrings.analyzeCrop,
                  onPressed: _analyzeCrop,
                  icon: Icons.camera_alt,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalysisSection(CropAnalysisEntity analysis) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Analyzed on ${analysis.analysisDate.formatAsReadableDate()}',
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 8),
        
        // Disease Detection
        if (analysis.diseaseDetection != null) ...[
          _buildAnalysisItem(
            'Disease Detection',
            analysis.diseaseDetection!.isDetected
                ? analysis.diseaseDetection!.diseaseName ?? 'Unknown disease'
                : 'No disease detected',
            analysis.diseaseDetection!.isDetected ? AppColors.error : AppColors.success,
          ),
        ],
        
        // Watering Needs
        _buildAnalysisItem(
          'Watering Needs',
          analysis.wateringNeeds.status,
          _getWateringNeedsColor(analysis.wateringNeeds.status),
        ),
        
        // Growth Stage Info
        _buildAnalysisItem(
          'Growth Stage',
          analysis.growthStageInfo.currentStage,
          AppColors.info,
        ),
        
        // Confidence
        Text(
          'Confidence: ${(analysis.confidence * 100).toInt()}%',
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildAnalysisItem(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        children: [
          Icon(
            Icons.circle,
            size: 8,
            color: color,
          ),
          const SizedBox(width: 8),
          Text('$label: '),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  void _analyzeCrop() async {
    final image = await Helpers.pickImage(ImageSource.camera);
    if (image != null) {
      context.read<CropBloc>().add(
        CropAnalyzeRequested(
          cropId: widget.crop.id,
          imagePath: image.path,
        ),
      );
    }
  }

  IconData _getHealthIcon() {
    if (widget.crop.healthScore >= 0.8) return Icons.check_circle;
    if (widget.crop.healthScore >= 0.5) return Icons.warning;
    return Icons.error;
  }

  Color _getHealthColor() {
    if (widget.crop.healthScore >= 0.8) return AppColors.success;
    if (widget.crop.healthScore >= 0.5) return AppColors.warning;
    return AppColors.error;
  }

  Color _getWateringNeedsColor(String status) {
    switch (status.toLowerCase()) {
      case 'critical':
        return AppColors.error;
      case 'moderate':
        return AppColors.warning;
      default:
        return AppColors.success;
    }
  }
}