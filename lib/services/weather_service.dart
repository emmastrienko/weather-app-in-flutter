import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/weather_model.dart';

class WeatherService {
  static String get _apiKey => dotenv.env['OPENWEATHERMAP_API_KEY'] ?? '';
  static String get _baseUrl => dotenv.env['OPENWEATHERMAP_BASE_URL'] ?? 'https://api.openweathermap.org/data/2.5';
  static int get _timeoutSeconds => int.tryParse(dotenv.env['API_TIMEOUT_SECONDS'] ?? '30') ?? 30;

  Future<Weather> getCurrentWeather(double lat, double lon) async {
    if (_apiKey.isEmpty) {
      throw Exception('API key not found. Please check your .env file.');
    }
    
    final url = '$_baseUrl/weather?lat=$lat&lon=$lon&appid=$_apiKey&units=metric';
    
    try {
      final response = await http.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      ).timeout(Duration(seconds: _timeoutSeconds));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Weather.fromJson(data);
      } else if (response.statusCode == 401) {
        throw Exception('Invalid API key. Please check your configuration.');
      } else if (response.statusCode == 404) {
        throw Exception('Location not found.');
      } else {
        throw Exception('Failed to load weather data (${response.statusCode})');
      }
    } catch (e) {
      if (e.toString().contains('TimeoutException')) {
        throw Exception('Request timeout. Please check your internet connection.');
      }
      throw Exception('Error fetching weather: $e');
    }
  }

  Future<Weather> getWeatherByCity(String cityName) async {
    if (_apiKey.isEmpty) {
      throw Exception('API key not found. Please check your .env file.');
    }
    
    final url = '$_baseUrl/weather?q=$cityName&appid=$_apiKey&units=metric';
    
    try {
      final response = await http.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      ).timeout(Duration(seconds: _timeoutSeconds));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Weather.fromJson(data);
      } else if (response.statusCode == 401) {
        throw Exception('Invalid API key. Please check your configuration.');
      } else if (response.statusCode == 404) {
        throw Exception('City not found. Please check the spelling.');
      } else {
        throw Exception('Failed to load weather data (${response.statusCode})');
      }
    } catch (e) {
      if (e.toString().contains('TimeoutException')) {
        throw Exception('Request timeout. Please check your internet connection.');
      }
      throw Exception('Error fetching weather: $e');
    }
  }

  Future<List<WeatherForecast>> getForecast(double lat, double lon) async {
    if (_apiKey.isEmpty) {
      throw Exception('API key not found. Please check your .env file.');
    }
    
    final url = '$_baseUrl/forecast?lat=$lat&lon=$lon&appid=$_apiKey&units=metric';
    
    try {
      final response = await http.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      ).timeout(Duration(seconds: _timeoutSeconds));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<WeatherForecast> forecasts = [];
        
        for (var item in data['list']) {
          forecasts.add(WeatherForecast.fromJson(item));
        }
        
        return forecasts.take(5).toList(); // Return 5-day forecast
      } else if (response.statusCode == 401) {
        throw Exception('Invalid API key. Please check your configuration.');
      } else if (response.statusCode == 404) {
        throw Exception('Location not found.');
      } else {
        throw Exception('Failed to load forecast data (${response.statusCode})');
      }
    } catch (e) {
      if (e.toString().contains('TimeoutException')) {
        throw Exception('Request timeout. Please check your internet connection.');
      }
      throw Exception('Error fetching forecast: $e');
    }
  }

  Future<Position> getCurrentPosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permissions are permanently denied.');
    }

    return await Geolocator.getCurrentPosition();
  }
}