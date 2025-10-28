import 'package:equatable/equatable.dart';

class CropEntity extends Equatable {
  final String id;
  final String name;
  final String type;
  final DateTime plantingDate;
  final DateTime? expectedHarvestDate;
  final String? imageUrl;
  final double healthScore;
  final String growthStage;
  final List<CropAnalysisEntity> analyses;
  final LocationEntity location;
  final DateTime createdAt;
  final DateTime updatedAt;

  const CropEntity({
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

  CropAnalysisEntity? get latestAnalysis {
    if (analyses.isEmpty) return null;
    return analyses.reduce((a, b) => a.analysisDate.isAfter(b.analysisDate) ? a : b);
  }

  CropEntity copyWith({
    String? id,
    String? name,
    String? type,
    DateTime? plantingDate,
    DateTime? expectedHarvestDate,
    String? imageUrl,
    double? healthScore,
    String? growthStage,
    List<CropAnalysisEntity>? analyses,
    LocationEntity? location,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CropEntity(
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

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'planting_date': plantingDate.toIso8601String(),
      'expected_harvest_date': expectedHarvestDate?.toIso8601String(),
      'image_url': imageUrl,
      'health_score': healthScore,
      'growth_stage': growthStage,
      'analyses': analyses.map((a) => a.toJson()).toList(),
      'location': location.toJson(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory CropEntity.fromJson(Map<String, dynamic> json) {
    return CropEntity(
      id: json['id'],
      name: json['name'],
      type: json['type'],
      plantingDate: DateTime.parse(json['planting_date']),
      expectedHarvestDate: json['expected_harvest_date'] != null
          ? DateTime.parse(json['expected_harvest_date'])
          : null,
      imageUrl: json['image_url'],
      healthScore: json['health_score']?.toDouble() ?? 0.0,
      growthStage: json['growth_stage'] ?? '',
      analyses: (json['analyses'] as List<dynamic>?)
          ?.map((a) => CropAnalysisEntity.fromJson(a))
          .toList() ?? [],
      location: LocationEntity.fromJson(json['location']),
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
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

class CropAnalysisEntity extends Equatable {
  final String id;
  final String cropId;
  final DateTime analysisDate;
  final String imageUrl;
  final DiseaseDetectionEntity? diseaseDetection;
  final NutrientAnalysisEntity? nutrientAnalysis;
  final WateringNeedsEntity wateringNeeds;
  final GrowthStageInfoEntity growthStageInfo;
  final List<String> recommendations;
  final double confidence;

  const CropAnalysisEntity({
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

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'crop_id': cropId,
      'analysis_date': analysisDate.toIso8601String(),
      'image_url': imageUrl,
      'disease_detection': diseaseDetection?.toJson(),
      'nutrient_analysis': nutrientAnalysis?.toJson(),
      'watering_needs': wateringNeeds.toJson(),
      'growth_stage_info': growthStageInfo.toJson(),
      'recommendations': recommendations,
      'confidence': confidence,
    };
  }

  factory CropAnalysisEntity.fromJson(Map<String, dynamic> json) {
    return CropAnalysisEntity(
      id: json['id'],
      cropId: json['crop_id'],
      analysisDate: DateTime.parse(json['analysis_date']),
      imageUrl: json['image_url'],
      diseaseDetection: json['disease_detection'] != null
          ? DiseaseDetectionEntity.fromJson(json['disease_detection'])
          : null,
      nutrientAnalysis: json['nutrient_analysis'] != null
          ? NutrientAnalysisEntity.fromJson(json['nutrient_analysis'])
          : null,
      wateringNeeds: WateringNeedsEntity.fromJson(json['watering_needs']),
      growthStageInfo: GrowthStageInfoEntity.fromJson(json['growth_stage_info']),
      recommendations: List<String>.from(json['recommendations'] ?? []),
      confidence: json['confidence']?.toDouble() ?? 0.0,
    );
  }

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

class DiseaseDetectionEntity extends Equatable {
  final bool isDetected;
  final String? diseaseName;
  final double confidence;
  final String? description;
  final List<String> symptoms;
  final List<String> treatments;

  const DiseaseDetectionEntity({
    required this.isDetected,
    this.diseaseName,
    required this.confidence,
    this.description,
    this.symptoms = const [],
    this.treatments = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'is_detected': isDetected,
      'disease_name': diseaseName,
      'confidence': confidence,
      'description': description,
      'symptoms': symptoms,
      'treatments': treatments,
    };
  }

  factory DiseaseDetectionEntity.fromJson(Map<String, dynamic> json) {
    return DiseaseDetectionEntity(
      isDetected: json['is_detected'] ?? false,
      diseaseName: json['disease_name'],
      confidence: json['confidence']?.toDouble() ?? 0.0,
      description: json['description'],
      symptoms: List<String>.from(json['symptoms'] ?? []),
      treatments: List<String>.from(json['treatments'] ?? []),
    );
  }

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

class NutrientAnalysisEntity extends Equatable {
  final Map<String, double> nutrients;
  final List<String> deficiencies;
  final List<String> excesses;
  final List<String> recommendations;

  const NutrientAnalysisEntity({
    required this.nutrients,
    this.deficiencies = const [],
    this.excesses = const [],
    this.recommendations = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'nutrients': nutrients,
      'deficiencies': deficiencies,
      'excesses': excesses,
      'recommendations': recommendations,
    };
  }

  factory NutrientAnalysisEntity.fromJson(Map<String, dynamic> json) {
    return NutrientAnalysisEntity(
      nutrients: Map<String, double>.from(json['nutrients'] ?? {}),
      deficiencies: List<String>.from(json['deficiencies'] ?? []),
      excesses: List<String>.from(json['excesses'] ?? []),
      recommendations: List<String>.from(json['recommendations'] ?? []),
    );
  }

  @override
  List<Object?> get props => [nutrients, deficiencies, excesses, recommendations];
}

class WateringNeedsEntity extends Equatable {
  final String status;
  final int frequencyDays;
  final double amountLiters;
  final DateTime? nextWateringDate;
  final List<String> factors;

  const WateringNeedsEntity({
    required this.status,
    required this.frequencyDays,
    required this.amountLiters,
    this.nextWateringDate,
    this.factors = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'frequency_days': frequencyDays,
      'amount_liters': amountLiters,
      'next_watering_date': nextWateringDate?.toIso8601String(),
      'factors': factors,
    };
  }

  factory WateringNeedsEntity.fromJson(Map<String, dynamic> json) {
    return WateringNeedsEntity(
      status: json['status'] ?? '',
      frequencyDays: json['frequency_days'] ?? 0,
      amountLiters: json['amount_liters']?.toDouble() ?? 0.0,
      nextWateringDate: json['next_watering_date'] != null
          ? DateTime.parse(json['next_watering_date'])
          : null,
      factors: List<String>.from(json['factors'] ?? []),
    );
  }

  @override
  List<Object?> get props => [status, frequencyDays, amountLiters, nextWateringDate, factors];
}

class GrowthStageInfoEntity extends Equatable {
  final String currentStage;
  final String nextStage;
  final int daysInCurrentStage;
  final int daysToNextStage;
  final double progressPercentage;

  const GrowthStageInfoEntity({
    required this.currentStage,
    required this.nextStage,
    required this.daysInCurrentStage,
    required this.daysToNextStage,
    required this.progressPercentage,
  });

  Map<String, dynamic> toJson() {
    return {
      'current_stage': currentStage,
      'next_stage': nextStage,
      'days_in_current_stage': daysInCurrentStage,
      'days_to_next_stage': daysToNextStage,
      'progress_percentage': progressPercentage,
    };
  }

  factory GrowthStageInfoEntity.fromJson(Map<String, dynamic> json) {
    return GrowthStageInfoEntity(
      currentStage: json['current_stage'] ?? '',
      nextStage: json['next_stage'] ?? '',
      daysInCurrentStage: json['days_in_current_stage'] ?? 0,
      daysToNextStage: json['days_to_next_stage'] ?? 0,
      progressPercentage: json['progress_percentage']?.toDouble() ?? 0.0,
    );
  }

  @override
  List<Object?> get props => [
        currentStage,
        nextStage,
        daysInCurrentStage,
        daysToNextStage,
        progressPercentage,
      ];
}

class LocationEntity extends Equatable {
  final double latitude;
  final double longitude;
  final String? address;
  final String? city;
  final String? country;

  const LocationEntity({
    required this.latitude,
    required this.longitude,
    this.address,
    this.city,
    this.country,
  });

  Map<String, dynamic> toJson() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
      'city': city,
      'country': country,
    };
  }

  factory LocationEntity.fromJson(Map<String, dynamic> json) {
    return LocationEntity(
      latitude: json['latitude']?.toDouble() ?? 0.0,
      longitude: json['longitude']?.toDouble() ?? 0.0,
      address: json['address'],
      city: json['city'],
      country: json['country'],
    );
  }

  @override
  List<Object?> get props => [latitude, longitude, address, city, country];
}