import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'core/services/api_service.dart';
import 'core/services/location_service.dart';
import 'core/services/storage_service.dart';
import 'data/datasources/local/local_database.dart';
import 'data/datasources/remote/api_client.dart';
import 'data/repositories/crop_repository.dart';
import 'data/repositories/user_repository.dart';
import 'data/repositories/weather_repository.dart';
import 'domain/repositories/crop_repository.dart';
import 'domain/repositories/user_repository.dart';
import 'domain/repositories/weather_repository.dart';
import 'domain/usecases/add_crop_usecase.dart';
import 'domain/usecases/auth_usecase.dart';
import 'domain/usecases/get_weather_usecase.dart';
import 'injection_container.config.dart';
import 'presentation/blocs/auth_bloc/auth_bloc.dart';
import 'presentation/blocs/crop_bloc/crop_bloc.dart';
import 'presentation/blocs/weather_bloc/weather_bloc.dart';

final GetIt sl = GetIt.instance;

@injectableInit
Future<void> init() async {
  // Register all dependencies
  await $initGetIt(sl);
  
  // Initialize services that need async initialization
  final storageService = sl<StorageService>();
  await storageService.init();
}

// Abstract module for core services
@module
abstract class CoreModule {
  // Singleton services
  @lazySingleton
  ApiService get ApiService => ApiService();
  
  @lazySingleton
  StorageService get StorageService => StorageService();
  
  @lazySingleton
  LocationService get LocationService => LocationService();
  
  @lazySingleton
  LocalDatabase get LocalDatabase => LocalDatabase();
  
  @lazySingleton
  ApiClient get ApiClient => ApiClient(sl<ApiService>());
}

// Abstract module for repositories
@module
abstract class RepositoryModule {
  @lazySingleton
  CropRepositoryImpl get cropRepository => CropRepositoryImpl(
    sl<ApiService>() as LocalDatabase,
    sl<StorageService>() as ApiClient,
    sl<LocalDatabase>(),
    sl<ApiClient>(),
  );
  
  @lazySingleton
  WeatherRepositoryImpl get weatherRepository => WeatherRepositoryImpl(
    sl<ApiService>(),
    sl<LocationService>(),
    sl<StorageService>(),
    sl<LocalDatabase>(),
    sl<ApiClient>(),
  );
  
  @lazySingleton
  UserRepositoryImpl get userRepository => UserRepositoryImpl(
    sl<ApiService>(),
    sl<StorageService>(),
    sl<LocalDatabase>(),
    sl<ApiClient>(),
  );
}

// Abstract module for use cases
@module
abstract class UseCaseModule {
  @lazySingleton
  AuthUseCase get authUseCase => AuthUseCase(sl<UserRepository>());
  
  @lazySingleton
  GetWeatherUseCase get getWeatherUseCase => GetWeatherUseCase(sl<WeatherRepository>());
  
  @lazySingleton
  AddCropUseCase get addCropUseCase => AddCropUseCase(sl<CropRepository>());
  
  @lazySingleton
  AnalyzeCropUseCase get analyzeCropUseCase => AnalyzeCropUseCase(sl<CropRepository>());
}

// Abstract module for BLoCs
@module
abstract class BlocModule {
  @factoryMethod
  AuthBloc authBloc(AuthUseCase authUseCase) => AuthBloc(authUseCase);
  
  @factoryMethod
  WeatherBloc weatherBloc(GetWeatherUseCase getWeatherUseCase) => WeatherBloc(getWeatherUseCase);
  
  @factoryMethod
  CropBloc cropBloc(AddCropUseCase addCropUseCase, AnalyzeCropUseCase analyzeCropUseCase) => 
      CropBloc(addCropUseCase, analyzeCropUseCase);
}