import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class Helpers {
  static Future<File?> pickImage(ImageSource source) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: source);
    
    if (image != null) {
      return File(image.path);
    }
    
    return null;
  }
  
  static void showSnackBar(BuildContext context, String message, {Color? color}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        duration: const Duration(seconds: 3),
      ),
    );
  }
  
  static void showBottomSheet(BuildContext context, Widget content) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => content,
    );
  }
  
  static String formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
  
  static bool isImageFile(String path) {
    final extension = path.split('.').last.toLowerCase();
    return ['jpg', 'jpeg', 'png', 'gif', 'bmp'].contains(extension);
  }
  
  static Future<File> saveImageToFile(Uint8List imageBytes, String fileName) async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/$fileName');
    return await file.writeAsBytes(imageBytes);
  }
  
  static Future<bool> checkInternetConnection() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    }
  }
  
  static String getWeatherIconUrl(String iconCode) {
    return 'https://openweathermap.org/img/wn/$iconCode@2x.png';
  }
  
  static String getWeatherBackground(String weatherCondition) {
    switch (weatherCondition.toLowerCase()) {
      case 'clear':
        return 'assets/images/weather_sunny.jpg';
      case 'clouds':
        return 'assets/images/weather_cloudy.jpg';
      case 'rain':
      case 'drizzle':
        return 'assets/images/weather_rainy.jpg';
      case 'thunderstorm':
        return 'assets/images/weather_storm.jpg';
      case 'snow':
        return 'assets/images/weather_snow.jpg';
      default:
        return 'assets/images/weather_default.jpg';
    }
  }
  
  static String getCropHealthStatus(double healthScore) {
    if (healthScore >= 0.8) return 'Healthy';
    if (healthScore >= 0.5) return 'Moderate';
    return 'Critical';
  }
  
  static Color getCropHealthColor(double healthScore) {
    if (healthScore >= 0.8) return const Color(0xFF4CAF50);
    if (healthScore >= 0.5) return const Color(0xFFFF9800);
    return const Color(0xFFF44336);
  }
}