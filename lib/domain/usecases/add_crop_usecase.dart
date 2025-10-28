import 'package:dartz/dartz.dart';
import '../entities/crop_entity.dart';
import '../repositories/crop_repository.dart';
import '../../core/constants/app_constants.dart';

class AddCropUseCase {
  final CropRepository _repository;

  AddCropUseCase(this._repository);

  Future<Either<String, CropEntity>> execute(CropEntity crop) async {
    try {
      // Validate crop data
      final validationError = _validateCrop(crop);
      if (validationError != null) {
        return Left(validationError);
      }

      // Check if crop type is supported
      if (!AppConstants.cropTypes.contains(crop.type)) {
        return Left('Crop type "${crop.type}" is not supported');
      }

      // Calculate expected harvest date if not provided
      if (crop.expectedHarvestDate == null) {
        final expectedHarvest = _calculateExpectedHarvest(crop);
        crop = crop.copyWith(expectedHarvestDate: expectedHarvest);
      }

      return await _repository.addCrop(crop);
    } catch (e) {
      return Left(e.toString());
    }
  }

  String? _validateCrop(CropEntity crop) {
    if (crop.name.isEmpty) {
      return 'Crop name is required';
    }

    if (crop.type.isEmpty) {
      return 'Crop type is required';
    }

    if (crop.plantingDate.isAfter(DateTime.now())) {
      return 'Planting date cannot be in the future';
    }

    if (crop.expectedHarvestDate != null &&
        crop.expectedHarvestDate!.isBefore(crop.plantingDate)) {
      return 'Expected harvest date must be after planting date';
    }

    return null;
  }

  DateTime _calculateExpectedHarvest(CropEntity crop) {
    // Average growing periods in days for different crop types
    final Map<String, int> growingPeriods = {
      'Wheat': 120,
      'Rice': 140,
      'Corn': 90,
      'Soybean': 100,
      'Cotton': 160,
      'Barley': 100,
      'Sorghum': 110,
      'Millet': 80,
      'Potato': 90,
      'Tomato': 75,
    };

    final days = growingPeriods[crop.type] ?? 100;
    return crop.plantingDate.add(Duration(days: days));
  }
}