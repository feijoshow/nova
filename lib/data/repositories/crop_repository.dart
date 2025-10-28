import 'package:dartz/dartz.dart';
import '../../domain/entities/crop_entity.dart';
import '../../domain/repositories/crop_repository.dart';
import '../datasources/local/local_database.dart';
import '../datasources/remote/api_client.dart';
import '../../core/utils/helpers.dart';

class CropRepositoryImpl implements CropRepository {
  final LocalDatabase _localDatabase;
  final ApiClient _apiClient;

  CropRepositoryImpl(
    this._localDatabase,
    this._apiClient, LocalDatabase localDatabase, [ApiClient apiClient],
  );

  @override
  Future<Either<String, List<CropEntity>>> getCrops() async {
    try {
      // Try to get from local database first
      final localCrops = await _localDatabase.getCrops();
      if (localCrops.isNotEmpty) {
        return Right(localCrops);
      }

      // If no local data, fetch from API
      final response = await _apiClient.getCrops();
      final crops = (response['crops'] as List)
          .map((cropJson) => CropEntity.fromJson(cropJson))
          .toList();

      // Save to local database
      await _localDatabase.saveCrops(crops);

      return Right(crops);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, CropEntity>> getCropById(String id) async {
    try {
      // Try local database first
      final localCrop = await _localDatabase.getCropById(id);
      if (localCrop != null) {
        return Right(localCrop);
      }

      // Fetch from API
      final response = await _apiClient.getCropById(id);
      final crop = CropEntity.fromJson(response);

      // Save to local database
      await _localDatabase.saveCrop(crop);

      return Right(crop);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, CropEntity>> addCrop(CropEntity crop) async {
    try {
      // Send to API
      final response = await _apiClient.addCrop(crop.toJson());
      final newCrop = CropEntity.fromJson(response);

      // Save to local database
      await _localDatabase.saveCrop(newCrop);

      return Right(newCrop);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, CropEntity>> updateCrop(CropEntity crop) async {
    try {
      // Send to API
      final response = await _apiClient.updateCrop(crop.id, crop.toJson());
      final updatedCrop = CropEntity.fromJson(response);

      // Update local database
      await _localDatabase.updateCrop(updatedCrop);

      return Right(updatedCrop);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> deleteCrop(String id) async {
    try {
      // Delete from API
      await _apiClient.deleteCrop(id);

      // Delete from local database
      await _localDatabase.deleteCrop(id);

      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, CropAnalysisEntity>> analyzeCrop(
    String cropId,
    String imagePath,
    Map<String, dynamic> additionalData,
  ) async {
    try {
      // Send image to API for analysis
      final response = await _apiClient.analyzeCrop(cropId, imagePath, additionalData);
      final analysis = CropAnalysisEntity.fromJson(response);

      // Save analysis to local database
      await _localDatabase.saveCropAnalysis(analysis);

      // Update crop health score
      final crop = await _localDatabase.getCropById(cropId);
      if (crop != null) {
        final updatedCrop = crop.copyWith(
          healthScore: _calculateHealthScore(analysis),
          updatedAt: DateTime.now(),
        );
        await _localDatabase.updateCrop(updatedCrop);
      }

      return Right(analysis);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, List<CropAnalysisEntity>>> getCropAnalyses(String cropId) async {
    try {
      final analyses = await _localDatabase.getCropAnalyses(cropId);
      return Right(analyses);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, List<String>>> getCropTypes() async {
    try {
      // Return predefined crop types
      return const Right([
        'Wheat', 'Rice', 'Corn', 'Soybean', 'Cotton', 
        'Barley', 'Sorghum', 'Millet', 'Potato', 'Tomato'
      ]);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Map<String, dynamic>>> getCropRecommendations(
    String cropType,
    Map<String, dynamic> conditions,
  ) async {
    try {
      final response = await _apiClient.getCropRecommendations(cropType, conditions);
      return Right(response);
    } catch (e) {
      return Left(e.toString());
    }
  }

  double _calculateHealthScore(CropAnalysisEntity analysis) {
    double score = 1.0;

    // Disease detection impact
    if (analysis.diseaseDetection?.isDetected == true) {
      score -= 0.3;
    }

    // Nutrient deficiencies impact
    if (analysis.nutrientAnalysis != null) {
      score -= (analysis.nutrientAnalysis!.deficiencies.length * 0.1);
    }

    // Watering needs impact
    if (analysis.wateringNeeds.status == 'Critical') {
      score -= 0.2;
    } else if (analysis.wateringNeeds.status == 'Moderate') {
      score -= 0.1;
    }

    // Ensure score is between 0 and 1
    return score.clamp(0.0, 1.0);
  }
}