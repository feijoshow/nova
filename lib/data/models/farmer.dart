import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'farmer.g.dart';

@JsonSerializable()
class Farmer extends Equatable {
  final String id;
  final String name;
  final String email;
  final String? phoneNumber;
  final String? profileImageUrl;
  final FarmInfo farmInfo;
  final Map<String, dynamic> preferences;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Farmer({
    required this.id,
    required this.name,
    required this.email,
    this.phoneNumber,
    this.profileImageUrl,
    required this.farmInfo,
    this.preferences = const {},
    required this.createdAt,
    required this.updatedAt,
  });

  factory Farmer.fromJson(Map<String, dynamic> json) => _$FarmerFromJson(json);
  Map<String, dynamic> toJson() => _$FarmerToJson(this);

  Farmer copyWith({
    String? id,
    String? name,
    String? email,
    String? phoneNumber,
    String? profileImageUrl,
    FarmInfo? farmInfo,
    Map<String, dynamic>? preferences,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Farmer(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      farmInfo: farmInfo ?? this.farmInfo,
      preferences: preferences ?? this.preferences,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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

@JsonSerializable()
class FarmInfo extends Equatable {
  final String name;
  final double size;
  final String sizeUnit;
  final Map<String, dynamic> location;
  final String? description;
  final List<String> cropTypes;
  final String soilType;
  final String irrigationSystem;

  const FarmInfo({
    required this.name,
    required this.size,
    required this.sizeUnit,
    required this.location,
    this.description,
    this.cropTypes = const [],
    required this.soilType,
    required this.irrigationSystem,
  });

  factory FarmInfo.fromJson(Map<String, dynamic> json) => _$FarmInfoFromJson(json);
  Map<String, dynamic> toJson() => _$FarmInfoToJson(this);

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