part of 'crop_bloc.dart';

abstract class CropState extends Equatable {
  const CropState();

  @override
  List<Object> get props => [];
}

class CropInitial extends CropState {
  const CropInitial();
}

class CropLoading extends CropState {
  const CropLoading();
}

class CropLoaded extends CropState {
  final List<CropEntity> crops;

  const CropLoaded(this.crops);

  @override
  List<Object> get props => [crops];
}

class CropSelected extends CropState {
  final CropEntity crop;

  const CropSelected(this.crop);

  @override
  List<Object> get props => [crop];
}

class CropAnalysisLoading extends CropState {
  const CropAnalysisLoading();
}

class CropAnalysisCompleted extends CropState {
  final CropAnalysisEntity analysis;

  const CropAnalysisCompleted(this.analysis);

  @override
  List<Object> get props => [analysis];
}

class CropAnalysesLoaded extends CropState {
  final List<CropAnalysisEntity> analyses;

  const CropAnalysesLoaded(this.analyses);

  @override
  List<Object> get props => [analyses];
}

class CropError extends CropState {
  final String message;

  const CropError(this.message);

  @override
  List<Object> get props => [message];
}