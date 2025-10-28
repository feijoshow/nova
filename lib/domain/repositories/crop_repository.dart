import 'package:dartz/dartz.dart';
import '../entities/crop_entity.dart';

abstract class CropRepository {
  Future<Either<String, List<CropEntity>>> getCrops();
  Future<Either<String, CropEntity>> getCropById(String id);
  Future<Either<String, CropEntity>> addCrop(CropEntity crop);
  Future<Either<String, CropEntity>> updateCrop(CropEntity crop);
  Future<Either<String, void>> deleteCrop(String id);
  Future<Either<String, CropAnalysisEntity>> analyzeCrop(
    String cropId,
    String imagePath,
    Map<String, dynamic> additionalData,
  );
  Future<Either<String, List<CropAnalysisEntity>>> getCropAnalyses(String cropId);
  Future<Either<String, List<String>>> getCropTypes();
  Future<Either<String, Map<String, dynamic>>> getCropRecommendations(
    String cropType,
    Map<String, dynamic> conditions,
  );
}