import 'package:flutter/material.dart';

class WeatherUtils {
  static IconData getWeatherIcon(String condition) {
    switch (condition.toLowerCase()) {
      case 'clear':
        return Icons.wb_sunny;
      case 'clouds':
        return Icons.cloud;
      case 'rain':
        return Icons.grain;
      case 'drizzle':
        return Icons.grain;
      case 'thunderstorm':
        return Icons.flash_on;
      case 'snow':
        return Icons.ac_unit;
      case 'mist':
      case 'smoke':
      case 'haze':
      case 'dust':
      case 'fog':
      case 'sand':
      case 'ash':
      case 'squall':
      case 'tornado':
        return Icons.blur_on;
      default:
        return Icons.wb_cloudy;
    }
  }

  static List<Color> getGradientColors(String condition) {
    switch (condition.toLowerCase()) {
      case 'clear':
        return [
          const Color(0xFF4FC3F7),
          const Color(0xFF29B6F6),
          const Color(0xFF03A9F4),
        ];
      case 'clouds':
        return [
          const Color(0xFF78909C),
          const Color(0xFF607D8B),
          const Color(0xFF546E7A),
        ];
      case 'rain':
      case 'drizzle':
        return [
          const Color(0xFF546E7A),
          const Color(0xFF455A64),
          const Color(0xFF37474F),
        ];
      case 'thunderstorm':
        return [
          const Color(0xFF424242),
          const Color(0xFF212121),
          const Color(0xFF000000),
        ];
      case 'snow':
        return [
          const Color(0xFFE3F2FD),
          const Color(0xFFBBDEFB),
          const Color(0xFF90CAF9),
        ];
      case 'mist':
      case 'fog':
      case 'haze':
        return [
          const Color(0xFF90A4AE),
          const Color(0xFF78909C),
          const Color(0xFF607D8B),
        ];
      default:
        return [
          const Color(0xFF1E3A8A),
          const Color(0xFF1E40AF),
          const Color(0xFF1D4ED8),
        ];
    }
  }

  static String getWeatherDescription(String condition) {
    switch (condition.toLowerCase()) {
      case 'clear':
        return 'Clear sky';
      case 'clouds':
        return 'Cloudy';
      case 'rain':
        return 'Rainy';
      case 'drizzle':
        return 'Light rain';
      case 'thunderstorm':
        return 'Thunderstorm';
      case 'snow':
        return 'Snowy';
      case 'mist':
        return 'Misty';
      case 'fog':
        return 'Foggy';
      case 'haze':
        return 'Hazy';
      default:
        return condition;
    }
  }

  static Color getTemperatureColor(double temperature) {
    if (temperature <= 0) {
      return const Color(0xFF2196F3); // Blue for freezing
    } else if (temperature <= 10) {
      return const Color(0xFF03A9F4); // Light blue for cold
    } else if (temperature <= 20) {
      return const Color(0xFF4CAF50); // Green for mild
    } else if (temperature <= 30) {
      return const Color(0xFFFF9800); // Orange for warm
    } else {
      return const Color(0xFFF44336); // Red for hot
    }
  }
}