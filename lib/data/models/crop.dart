import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'crop.g.dart';

@JsonSerializable()
class Crop extends Equatable {
  final String id;
  final String name;
  final String type;
  final DateTime plantingDate;
  final DateTime? expectedHarvestDate;
  final String? imageUrl;
  final double healthScore;
  final String growthStage;
  final List<CropAnalysis> analyses;
  final Map<String, dynamic> location;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Crop({
    required this.id,
    required this.name,
    required this.type,
    required this.plantingDate,
    this.expectedHarvestDate,
    this.imageUrl,
    required this.healthScore,
    required this.growthStage,
    this.analyses = const [],
    required this.location,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Crop.fromJson(Map<String, dynamic> json) => _$CropFromJson(json);
  Map<String, dynamic> toJson() => _$CropToJson(this);

  Crop copyWith({
    String? id,
    String? name,
    String? type,
    DateTime? plantingDate,
    DateTime? expectedHarvestDate,
    String? imageUrl,
    double? healthScore,
    String? growthStage,
    List<CropAnalysis>? analyses,
    Map<String, dynamic>? location,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Crop(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      plantingDate: plantingDate ?? this.plantingDate,
      expectedHarvestDate: expectedHarvestDate ?? this.expectedHarvestDate,
      imageUrl: imageUrl ?? this.imageUrl,
      healthScore: healthScore ?? this.healthScore,
      growthStage: growthStage ?? this.growthStage,
      analyses: analyses ?? this.analyses,
      location: location ?? this.location,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  int get daysSincePlanting {
    return DateTime.now().difference(plantingDate).inDays;
  }

  int? get daysUntilHarvest {
    if (expectedHarvestDate == null) return null;
    return expectedHarvestDate!.difference(DateTime.now()).inDays;
  }

  String get healthStatus {
    if (healthScore >= 0.8) return 'Healthy';
    if (healthScore >= 0.5) return 'Moderate';
    return 'Critical';
  }

  @override
  List<Object?> get props => [
        id,
        name,
        type,
        plantingDate,
        expectedHarvestDate,
        imageUrl,
        healthScore,
        growthStage,
        analyses,
        location,
        createdAt,
        updatedAt,
      ];
}

@JsonSerializable()
class CropAnalysis extends Equatable {
  final String id;
  final String cropId;
  final DateTime analysisDate;
  final String imageUrl;
  final DiseaseDetection? diseaseDetection;
  final NutrientAnalysis? nutrientAnalysis;
  final WateringNeeds wateringNeeds;
  final GrowthStageInfo growthStageInfo;
  final List<String> recommendations;
  final double confidence;

  const CropAnalysis({
    required this.id,
    required this.cropId,
    required this.analysisDate,
    required this.imageUrl,
    this.diseaseDetection,
    this.nutrientAnalysis,
    required this.wateringNeeds,
    required this.growthStageInfo,
    this.recommendations = const [],
    required this.confidence,
  });

  factory CropAnalysis.fromJson(Map<String, dynamic> json) => _$CropAnalysisFromJson(json);
  Map<String, dynamic> toJson() => _$CropAnalysisToJson(this);

  @override
  List<Object?> get props => [
        id,
        cropId,
        analysisDate,
        imageUrl,
        diseaseDetection,
        nutrientAnalysis,
        wateringNeeds,
        growthStageInfo,
        recommendations,
        confidence,
      ];
}

@JsonSerializable()
class DiseaseDetection extends Equatable {
  final bool isDetected;
  final String? diseaseName;
  final double confidence;
  final String? description;
  final List<String> symptoms;
  final List<String> treatments;

  const DiseaseDetection({
    required this.isDetected,
    this.diseaseName,
    required this.confidence,
    this.description,
    this.symptoms = const [],
    this.treatments = const [],
  });

  factory DiseaseDetection.fromJson(Map<String, dynamic> json) => _$DiseaseDetectionFromJson(json);
  Map<String, dynamic> toJson() => _$DiseaseDetectionToJson(this);

  @override
  List<Object?> get props => [
        isDetected,
        diseaseName,
        confidence,
        description,
        symptoms,
        treatments,
      ];
}

@JsonSerializable()
class NutrientAnalysis extends Equatable {
  final Map<String, double> nutrients;
  final List<String> deficiencies;
  final List<String> excesses;
  final List<String> recommendations;

  const NutrientAnalysis({
    required this.nutrients,
    this.deficiencies = const [],
    this.excesses = const [],
    this.recommendations = const [],
  });

  factory NutrientAnalysis.fromJson(Map<String, dynamic> json) => _$NutrientAnalysisFromJson(json);
  Map<String, dynamic> toJson() => _$NutrientAnalysisToJson(this);

  @override
  List<Object?> get props => [nutrients, deficiencies, excesses, recommendations];
}

@JsonSerializable()
class WateringNeeds extends Equatable {
  final String status;
  final int frequencyDays;
  final double amountLiters;
  final String? nextWateringDate;
  final List<String> factors;

  const WateringNeeds({
    required this.status,
    required this.frequencyDays,
    required this.amountLiters,
    this.nextWateringDate,
    this.factors = const [],
  });

  factory WateringNeeds.fromJson(Map<String, dynamic> json) => _$WateringNeedsFromJson(json);
  Map<String, dynamic> toJson() => _$WateringNeedsToJson(this);

  @override
  List<Object?> get props => [status, frequencyDays, amountLiters, nextWateringDate, factors];
}

@JsonSerializable()
class GrowthStageInfo extends Equatable {
  final String currentStage;
  final String nextStage;
  final int daysInCurrentStage;
  final int daysToNextStage;
  final double progressPercentage;

  const GrowthStageInfo({
    required this.currentStage,
    required this.nextStage,
    required this.daysInCurrentStage,
    required this.daysToNextStage,
    required this.progressPercentage,
  });

  factory GrowthStageInfo.fromJson(Map<String, dynamic> json) => _$GrowthStageInfoFromJson(json);
  Map<String, dynamic> toJson() => _$GrowthStageInfoToJson(this);

  @override
  List<Object?> get props => [
        currentStage,
        nextStage,
        daysInCurrentStage,
        daysToNextStage,
        progressPercentage,
      ];
}