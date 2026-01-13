import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../models/weather.dart';

class WeatherService {
  static const String apiKey = '8b66e3697517a406eb754bfec71bd9c6';


  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';
  static Future<Weather> getWeather(String cityName) async {
    try {
      String url = '$baseUrl?q=$cityName&appid=$apiKey&units=metric';


      if (kIsWeb) {
        url = 'https://corsproxy.io/?' + Uri.encodeComponent(url);
      }

      final http.Response response = await http.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return Weather.fromJson(data);
      } else if (response.statusCode == 404) {
        throw Exception('City Not Found');
      } else {
        throw Exception('Failed to load weather');
      }
    } catch (e) {
      // Re-throw the exception so the UI can catch and display it
      throw Exception(e.toString());
    }
  }
}