import 'package:equatable/equatable.dart';

import 'crop_entity.dart';

class UserEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final String? phoneNumber;
  final String? profileImageUrl;
  final FarmInfoEntity farmInfo;
  final UserPreferencesEntity preferences;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    this.phoneNumber,
    this.profileImageUrl,
    required this.farmInfo,
    required this.preferences,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone_number': phoneNumber,
      'profile_image_url': profileImageUrl,
      'farm_info': farmInfo.toJson(),
      'preferences': preferences.toJson(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory UserEntity.fromJson(Map<String, dynamic> json) {
    return UserEntity(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phoneNumber: json['phone_number'],
      profileImageUrl: json['profile_image_url'],
      farmInfo: FarmInfoEntity.fromJson(json['farm_info']),
      preferences: UserPreferencesEntity.fromJson(json['preferences']),
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        phoneNumber,
        profileImageUrl,
        farmInfo,
        preferences,
        createdAt,
        updatedAt,
      ];
}

class FarmInfoEntity extends Equatable {
  final String name;
  final double size;
  final String sizeUnit;
  final LocationEntity location;
  final String? description;
  final List<String> cropTypes;
  final String soilType;
  final String irrigationSystem;

  const FarmInfoEntity({
    required this.name,
    required this.size,
    required this.sizeUnit,
    required this.location,
    this.description,
    this.cropTypes = const [],
    required this.soilType,
    required this.irrigationSystem,
  });

  String get formattedSize => '$size $sizeUnit';

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'size': size,
      'size_unit': sizeUnit,
      'location': location.toJson(),
      'description': description,
      'crop_types': cropTypes,
      'soil_type': soilType,
      'irrigation_system': irrigationSystem,
    };
  }

  factory FarmInfoEntity.fromJson(Map<String, dynamic> json) {
    return FarmInfoEntity(
      name: json['name'],
      size: json['size']?.toDouble() ?? 0.0,
      sizeUnit: json['size_unit'] ?? '',
      location: LocationEntity.fromJson(json['location']),
      description: json['description'],
      cropTypes: List<String>.from(json['crop_types'] ?? []),
      soilType: json['soil_type'] ?? '',
      irrigationSystem: json['irrigation_system'] ?? '',
    );
  }

  @override
  List<Object?> get props => [
        name,
        size,
        sizeUnit,
        location,
        description,
        cropTypes,
        soilType,
        irrigationSystem,
      ];
}

class UserPreferencesEntity extends Equatable {
  final String language;
  final String temperatureUnit;
  final String distanceUnit;
  final bool notificationsEnabled;
  final bool weatherAlertsEnabled;
  final bool cropAnalysisRemindersEnabled;
  final Map<String, dynamic> customSettings;

  const UserPreferencesEntity({
    this.language = 'en',
    this.temperatureUnit = 'celsius',
    this.distanceUnit = 'kilometers',
    this.notificationsEnabled = true,
    this.weatherAlertsEnabled = true,
    this.cropAnalysisRemindersEnabled = true,
    this.customSettings = const {},
  });

  Map<String, dynamic> toJson() {
    return {
      'language': language,
      'temperature_unit': temperatureUnit,
      'distance_unit': distanceUnit,
      'notifications_enabled': notificationsEnabled,
      'weather_alerts_enabled': weatherAlertsEnabled,
      'crop_analysis_reminders_enabled': cropAnalysisRemindersEnabled,
      'custom_settings': customSettings,
    };
  }

  factory UserPreferencesEntity.fromJson(Map<String, dynamic> json) {
    return UserPreferencesEntity(
      language: json['language'] ?? 'en',
      temperatureUnit: json['temperature_unit'] ?? 'celsius',
      distanceUnit: json['distance_unit'] ?? 'kilometers',
      notificationsEnabled: json['notifications_enabled'] ?? true,
      weatherAlertsEnabled: json['weather_alerts_enabled'] ?? true,
      cropAnalysisRemindersEnabled: json['crop_analysis_reminders_enabled'] ?? true,
      customSettings: Map<String, dynamic>.from(json['custom_settings'] ?? {}),
    );
  }

  @override
  List<Object?> get props => [
        language,
        temperatureUnit,
        distanceUnit,
        notificationsEnabled,
        weatherAlertsEnabled,
        cropAnalysisRemindersEnabled,
        customSettings,
      ];
}