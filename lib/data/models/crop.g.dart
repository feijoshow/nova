// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crop.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Crop _$CropFromJson(Map<String, dynamic> json) => Crop(
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['type'] as String,
      plantingDate: DateTime.parse(json['plantingDate'] as String),
      expectedHarvestDate: json['expectedHarvestDate'] == null
          ? null
          : DateTime.parse(json['expectedHarvestDate'] as String),
      imageUrl: json['imageUrl'] as String?,
      healthScore: (json['healthScore'] as num).toDouble(),
      growthStage: json['growthStage'] as String,
      analyses: (json['analyses'] as List<dynamic>?)
              ?.map((e) => CropAnalysis.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      location: json['location'] as Map<String, dynamic>,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$CropToJson(Crop instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'plantingDate': instance.plantingDate.toIso8601String(),
      'expectedHarvestDate': instance.expectedHarvestDate?.toIso8601String(),
      'imageUrl': instance.imageUrl,
      'healthScore': instance.healthScore,
      'growthStage': instance.growthStage,
      'analyses': instance.analyses,
      'location': instance.location,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

CropAnalysis _$CropAnalysisFromJson(Map<String, dynamic> json) => CropAnalysis(
      id: json['id'] as String,
      cropId: json['cropId'] as String,
      analysisDate: DateTime.parse(json['analysisDate'] as String),
      imageUrl: json['imageUrl'] as String,
      diseaseDetection: json['diseaseDetection'] == null
          ? null
          : DiseaseDetection.fromJson(
              json['diseaseDetection'] as Map<String, dynamic>),
      nutrientAnalysis: json['nutrientAnalysis'] == null
          ? null
          : NutrientAnalysis.fromJson(
              json['nutrientAnalysis'] as Map<String, dynamic>),
      wateringNeeds:
          WateringNeeds.fromJson(json['wateringNeeds'] as Map<String, dynamic>),
      growthStageInfo: GrowthStageInfo.fromJson(
          json['growthStageInfo'] as Map<String, dynamic>),
      recommendations: (json['recommendations'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      confidence: (json['confidence'] as num).toDouble(),
    );

Map<String, dynamic> _$CropAnalysisToJson(CropAnalysis instance) =>
    <String, dynamic>{
      'id': instance.id,
      'cropId': instance.cropId,
      'analysisDate': instance.analysisDate.toIso8601String(),
      'imageUrl': instance.imageUrl,
      'diseaseDetection': instance.diseaseDetection,
      'nutrientAnalysis': instance.nutrientAnalysis,
      'wateringNeeds': instance.wateringNeeds,
      'growthStageInfo': instance.growthStageInfo,
      'recommendations': instance.recommendations,
      'confidence': instance.confidence,
    };

DiseaseDetection _$DiseaseDetectionFromJson(Map<String, dynamic> json) =>
    DiseaseDetection(
      isDetected: json['isDetected'] as bool,
      diseaseName: json['diseaseName'] as String?,
      confidence: (json['confidence'] as num).toDouble(),
      description: json['description'] as String?,
      symptoms: (json['symptoms'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      treatments: (json['treatments'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$DiseaseDetectionToJson(DiseaseDetection instance) =>
    <String, dynamic>{
      'isDetected': instance.isDetected,
      'diseaseName': instance.diseaseName,
      'confidence': instance.confidence,
      'description': instance.description,
      'symptoms': instance.symptoms,
      'treatments': instance.treatments,
    };

NutrientAnalysis _$NutrientAnalysisFromJson(Map<String, dynamic> json) =>
    NutrientAnalysis(
      nutrients: (json['nutrients'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
      deficiencies: (json['deficiencies'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      excesses: (json['excesses'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      recommendations: (json['recommendations'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$NutrientAnalysisToJson(NutrientAnalysis instance) =>
    <String, dynamic>{
      'nutrients': instance.nutrients,
      'deficiencies': instance.deficiencies,
      'excesses': instance.excesses,
      'recommendations': instance.recommendations,
    };

WateringNeeds _$WateringNeedsFromJson(Map<String, dynamic> json) =>
    WateringNeeds(
      status: json['status'] as String,
      frequencyDays: (json['frequencyDays'] as num).toInt(),
      amountLiters: (json['amountLiters'] as num).toDouble(),
      nextWateringDate: json['nextWateringDate'] as String?,
      factors: (json['factors'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$WateringNeedsToJson(WateringNeeds instance) =>
    <String, dynamic>{
      'status': instance.status,
      'frequencyDays': instance.frequencyDays,
      'amountLiters': instance.amountLiters,
      'nextWateringDate': instance.nextWateringDate,
      'factors': instance.factors,
    };

GrowthStageInfo _$GrowthStageInfoFromJson(Map<String, dynamic> json) =>
    GrowthStageInfo(
      currentStage: json['currentStage'] as String,
      nextStage: json['nextStage'] as String,
      daysInCurrentStage: (json['daysInCurrentStage'] as num).toInt(),
      daysToNextStage: (json['daysToNextStage'] as num).toInt(),
      progressPercentage: (json['progressPercentage'] as num).toDouble(),
    );

Map<String, dynamic> _$GrowthStageInfoToJson(GrowthStageInfo instance) =>
    <String, dynamic>{
      'currentStage': instance.currentStage,
      'nextStage': instance.nextStage,
      'daysInCurrentStage': instance.daysInCurrentStage,
      'daysToNextStage': instance.daysToNextStage,
      'progressPercentage': instance.progressPercentage,
    };
