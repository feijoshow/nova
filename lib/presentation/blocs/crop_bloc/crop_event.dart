part of 'crop_bloc.dart';

abstract class CropEvent extends Equatable {
  const CropEvent();

  @override
  List<Object> get props => [];
}

class CropFetchRequested extends CropEvent {
  const CropFetchRequested();
}

class CropAddRequested extends CropEvent {
  final CropEntity crop;

  const CropAddRequested(this.crop);

  @override
  List<Object> get props => [crop];
}

class CropUpdateRequested extends CropEvent {
  final CropEntity crop;

  const CropUpdateRequested(this.crop);

  @override
  List<Object> get props => [crop];
}

class CropDeleteRequested extends CropEvent {
  final String cropId;

  const CropDeleteRequested(this.cropId);

  @override
  List<Object> get props => [cropId];
}

class CropAnalyzeRequested extends CropEvent {
  final String cropId;
  final String imagePath;
  final Map<String, dynamic> additionalData;

  const CropAnalyzeRequested({
    required this.cropId,
    required this.imagePath,
    this.additionalData = const {},
  });

  @override
  List<Object> get props => [cropId, imagePath, additionalData];
}

class CropAnalysesFetchRequested extends CropEvent {
  final String cropId;

  const CropAnalysesFetchRequested(this.cropId);

  @override
  List<Object> get props => [cropId];
}

class CropSelect extends CropEvent {
  final CropEntity crop;

  const CropSelect(this.crop);

  @override
  List<Object> get props => [crop];
}