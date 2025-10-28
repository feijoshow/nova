class AppConstants {
  // App info
  static const String appName = 'AgriNova';
  static const String appVersion = '1.0.0';
  
  // API endpoints
  static const String weatherApiBaseUrl = 'https://api.openweathermap.org/data/2.5';
  static const String cropAnalysisApiUrl = 'https://api.agrinova.ai/analyze';
  
  // Storage keys
  static const String userTokenKey = 'user_token';
  static const String userProfileKey = 'user_profile';
  static const String lastLocationKey = 'last_location';
  static const String cropsKey = 'crops_data';
  
  // App settings
  static const int maxImageSize = 5 * 1024 * 1024; // 5MB
  static const int httpTimeout = 30000; // 30 seconds
  
  // Crop growth stages
  static const List<String> cropGrowthStages = [
    'Seedling',
    'Vegetative',
    'Flowering',
    'Fruiting',
    'Harvest'
  ];
  
  // Weather conditions
  static const List<String> weatherConditions = [
    'Clear', 'Clouds', 'Rain', 'Drizzle', 'Thunderstorm', 
    'Snow', 'Mist', 'Fog', 'Haze'
  ];
  
  // Crop types
  static const List<String> cropTypes = [
    'Wheat', 'Rice', 'Corn', 'Soybean', 'Cotton', 
    'Barley', 'Sorghum', 'Millet', 'Potato', 'Tomato'
  ];
}