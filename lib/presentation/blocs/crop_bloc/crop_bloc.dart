import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/crop_entity.dart';
import '../../../domain/usecases/add_crop_usecase.dart';
import '../../../domain/usecases/analyze_crop_usecase.dart';

part 'crop_event.dart';
part 'crop_state.dart';

class CropBloc extends Bloc<CropEvent, CropState> {
  final AddCropUseCase _addCropUseCase;
  final AnalyzeCropUseCase _analyzeCropUseCase;

  CropBloc(
    this._addCropUseCase,
    this._analyzeCropUseCase,
  ) : super(const CropInitial()) {
    on<CropFetchRequested>(_onCropFetchRequested);
    on<CropAddRequested>(_onCropAddRequested);
    on<CropUpdateRequested>(_onCropUpdateRequested);
    on<CropDeleteRequested>(_onCropDeleteRequested);
    on<CropAnalyzeRequested>(_onCropAnalyzeRequested);
    on<CropAnalysesFetchRequested>(_onCropAnalysesFetchRequested);
    on<CropSelect>(_onCropSelect);
  }

  Future<void> _onCropFetchRequested(
    CropFetchRequested event,
    Emitter<CropState> emit,
  ) async {
    emit(const CropLoading());
    // Implementation would call repository to fetch crops
    // For now, emit empty state
    emit(const CropLoaded([]));
  }

  Future<void> _onCropAddRequested(
    CropAddRequested event,
    Emitter<CropState> emit,
  ) async {
    emit(const CropLoading());
    final result = await _addCropUseCase.execute(event.crop);
    
    result.fold(
      (failure) => emit(CropError(failure)),
      (crop) {
        final currentState = state;
        if (currentState is CropLoaded) {
          final updatedCrops = [...currentState.crops, crop];
          emit(CropLoaded(updatedCrops));
        } else {
          emit(CropLoaded([crop]));
        }
      },
    );
  }

  Future<void> _onCropUpdateRequested(
    CropUpdateRequested event,
    Emitter<CropState> emit,
  ) async {
    final currentState = state;
    if (currentState is CropLoaded) {
      final updatedCrops = currentState.crops.map((crop) {
        return crop.id == event.crop.id ? event.crop : crop;
      }).toList();
      emit(CropLoaded(updatedCrops));
    }
  }

  Future<void> _onCropDeleteRequested(
    CropDeleteRequested event,
    Emitter<CropState> emit,
  ) async {
    final currentState = state;
    if (currentState is CropLoaded) {
      final updatedCrops = currentState.crops
          .where((crop) => crop.id != event.cropId)
          .toList();
      emit(CropLoaded(updatedCrops));
    }
  }

  Future<void> _onCropAnalyzeRequested(
    CropAnalyzeRequested event,
    Emitter<CropState> emit,
  ) async {
    emit(const CropAnalysisLoading());
    final result = await _analyzeCropUseCase.execute(
      event.cropId,
      event.imagePath,
      event.additionalData,
    );
    
    result.fold(
      (failure) => emit(CropError(failure)),
      (analysis) => emit(CropAnalysisCompleted(analysis)),
    );
  }

  Future<void> _onCropAnalysesFetchRequested(
    CropAnalysesFetchRequested event,
    Emitter<CropState> emit,
  ) async {
    final result = await _analyzeCropUseCase.getCropAnalyses(event.cropId);
    
    result.fold(
      (failure) => emit(CropError(failure)),
      (analyses) => emit(CropAnalysesLoaded(analyses)),
    );
  }

  Future<void> _onCropSelect(
    CropSelect event,
    Emitter<CropState> emit,
  ) async {
    emit(CropSelected(event.crop));
  }
}