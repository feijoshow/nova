// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'farmer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Farmer _$FarmerFromJson(Map<String, dynamic> json) => Farmer(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      phoneNumber: json['phoneNumber'] as String?,
      profileImageUrl: json['profileImageUrl'] as String?,
      farmInfo: FarmInfo.fromJson(json['farmInfo'] as Map<String, dynamic>),
      preferences: json['preferences'] as Map<String, dynamic>? ?? const {},
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$FarmerToJson(Farmer instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'phoneNumber': instance.phoneNumber,
      'profileImageUrl': instance.profileImageUrl,
      'farmInfo': instance.farmInfo,
      'preferences': instance.preferences,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

FarmInfo _$FarmInfoFromJson(Map<String, dynamic> json) => FarmInfo(
      name: json['name'] as String,
      size: (json['size'] as num).toDouble(),
      sizeUnit: json['sizeUnit'] as String,
      location: json['location'] as Map<String, dynamic>,
      description: json['description'] as String?,
      cropTypes: (json['cropTypes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      soilType: json['soilType'] as String,
      irrigationSystem: json['irrigationSystem'] as String,
    );

Map<String, dynamic> _$FarmInfoToJson(FarmInfo instance) => <String, dynamic>{
      'name': instance.name,
      'size': instance.size,
      'sizeUnit': instance.sizeUnit,
      'location': instance.location,
      'description': instance.description,
      'cropTypes': instance.cropTypes,
      'soilType': instance.soilType,
      'irrigationSystem': instance.irrigationSystem,
    };
