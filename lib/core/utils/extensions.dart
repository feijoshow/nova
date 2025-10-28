import 'package:intl/intl.dart';

extension DateTimeExtensions on DateTime {
  String formatAsDate() {
    return DateFormat('yyyy-MM-dd').format(this);
  }
  
  String formatAsReadableDate() {
    return DateFormat('MMM dd, yyyy').format(this);
  }
  
  String formatAsDateTime() {
    return DateFormat('MMM dd, yyyy - hh:mm a').format(this);
  }
  
  bool isSameDay(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }
  
  int daysDifference(DateTime other) {
    return difference(other).inDays.abs();
  }
}

extension StringExtensions on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  }
  
  String titleCase() {
    return split(' ').map((word) => word.capitalize()).join(' ');
  }
  
  bool isValidEmail() {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(this);
  }
  
  String truncate(int length, {String suffix = '...'}) {
    if (length >= this.length) return this;
    return '${substring(0, length)}$suffix';
  }
}

extension DoubleExtensions on double {
  String formatTemperature() {
    return '${toStringAsFixed(1)}°C';
  }
  
  String formatPercentage() {
    return '${toStringAsFixed(1)}%';
  }
  
  String formatSpeed() {
    return '${toStringAsFixed(1)} km/h';
  }
  
  String formatPrecipitation() {
    return '${toStringAsFixed(1)} mm';
  }
}

extension IntExtensions on int {
  String formatDays() {
    return '$this day${this != 1 ? 's' : ''}';
  }
}