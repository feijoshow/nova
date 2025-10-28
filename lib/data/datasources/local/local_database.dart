import 'dart:convert';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../domain/entities/crop_entity.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/entities/weather_entity.dart';

class LocalDatabase {
  static Database? _database;
  static const String _dbName = 'agrinova.db';
  static const int _dbVersion = 1;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, _dbName);

    return await openDatabase(
      path,
      version: _dbVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // Create farmers table
    await db.execute('''
      CREATE TABLE farmers (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        email TEXT NOT NULL,
        phone_number TEXT,
        profile_image_url TEXT,
        farm_info TEXT NOT NULL,
        preferences TEXT,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL
      )
    ''');

    // Create crops table
    await db.execute('''
      CREATE TABLE crops (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        type TEXT NOT NULL,
        planting_date TEXT NOT NULL,
        expected_harvest_date TEXT,
        image_url TEXT,
        health_score REAL NOT NULL,
        growth_stage TEXT NOT NULL,
        location TEXT NOT NULL,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL
      )
    ''');

    // Create crop_analyses table
    await db.execute('''
      CREATE TABLE crop_analyses (
        id TEXT PRIMARY KEY,
        crop_id TEXT NOT NULL,
        analysis_date TEXT NOT NULL,
        image_url TEXT NOT NULL,
        disease_detection TEXT,
        nutrient_analysis TEXT,
        watering_needs TEXT NOT NULL,
        growth_stage_info TEXT NOT NULL,
        recommendations TEXT,
        confidence REAL NOT NULL,
        FOREIGN KEY (crop_id) REFERENCES crops (id) ON DELETE CASCADE
      )
    ''');

    // Create weather table
    await db.execute('''
      CREATE TABLE weather (
        id TEXT PRIMARY KEY,
        location TEXT NOT NULL,
        timestamp TEXT NOT NULL,
        current TEXT NOT NULL,
        hourly_forecast TEXT,
        daily_forecast TEXT,
        alerts TEXT
      )
    ''');

    // Create indexes
    await db.execute('CREATE INDEX idx_crops_farmer_id ON crops (id)');
    await db.execute('CREATE INDEX idx_crop_analyses_crop_id ON crop_analyses (crop_id)');
    await db.execute('CREATE INDEX idx_weather_timestamp ON weather (timestamp)');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // Handle database upgrades here
  }

  // Farmer operations
  Future<void> saveFarmer(UserEntity farmer) async {
    final db = await database;
    await db.insert(
      'farmers',
      farmer.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<UserEntity?> getFarmer(String id) async {
    final db = await database;
    final maps = await db.query(
      'farmers',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return UserEntity.fromJson(maps.first);
    }
    return null;
  }

  Future<void> updateFarmer(UserEntity farmer) async {
    final db = await database;
    await db.update(
      'farmers',
      farmer.toJson(),
      where: 'id = ?',
      whereArgs: [farmer.id],
    );
  }

  Future<void> clearUserData() async {
    final db = await database;
    await db.delete('farmers');
    await db.delete('crops');
    await db.delete('crop_analyses');
  }

  // Crop operations
  Future<void> saveCrop(CropEntity crop) async {
    final db = await database;
    await db.insert(
      'crops',
      crop.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> saveCrops(List<CropEntity> crops) async {
    final db = await database;
    final batch = db.batch();
    
    for (final crop in crops) {
      batch.insert(
        'crops',
        crop.toJson(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    
    await batch.commit();
  }

  Future<List<CropEntity>> getCrops() async {
    final db = await database;
    final maps = await db.query('crops', orderBy: 'created_at DESC');

    return maps.map((map) => CropEntity.fromJson(map)).toList();
  }

  Future<CropEntity?> getCropById(String id) async {
    final db = await database;
    final maps = await db.query(
      'crops',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return CropEntity.fromJson(maps.first);
    }
    return null;
  }

  Future<void> updateCrop(CropEntity crop) async {
    final db = await database;
    await db.update(
      'crops',
      crop.toJson(),
      where: 'id = ?',
      whereArgs: [crop.id],
    );
  }

  Future<void> deleteCrop(String id) async {
    final db = await database;
    await db.delete(
      'crops',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Crop analysis operations
  Future<void> saveCropAnalysis(CropAnalysisEntity analysis) async {
    final db = await database;
    await db.insert(
      'crop_analyses',
      analysis.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<CropAnalysisEntity>> getCropAnalyses(String cropId) async {
    final db = await database;
    final maps = await db.query(
      'crop_analyses',
      where: 'crop_id = ?',
      whereArgs: [cropId],
      orderBy: 'analysis_date DESC',
    );

    return maps.map((map) => CropAnalysisEntity.fromJson(map)).toList();
  }

  // Weather operations
  Future<void> saveWeather(WeatherEntity weather) async {
    final db = await database;
    await db.insert(
      'weather',
      weather.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<WeatherEntity?> getLatestWeather() async {
    final db = await database;
    final maps = await db.query(
      'weather',
      orderBy: 'timestamp DESC',
      limit: 1,
    );

    if (maps.isNotEmpty) {
      return WeatherEntity.fromJson(maps.first);
    }
    return null;
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
    _database = null;
  }
}