import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather.fromJson', () {
    test('should correctly parse a JSON object into a Weather model', () {
      // A realistic JSON sample for Manila from the OpenWeatherMap API.
      // This data represents a possible response from the server.
      const jsonString = '''
      {
        "coord": {
          "lon": 120.98,
          "lat": 14.6
        },
        "weather": [
          {
            "id": 804,
            "main": "Clouds",
            "description": "overcast clouds",
            "icon": "04n"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 28.0,
          "feels_like": 32.72,
          "temp_min": 28.0,
          "temp_max": 28.0,
          "pressure": 1009,
          "humidity": 78
        },
        "visibility": 10000,
        "wind": {
          "speed": 1.54,
          "deg": 200
        },
        "clouds": {
          "all": 100
        },
        "dt": 1673552077,
        "sys": {
          "type": 1,
          "id": 8160,
          "country": "PH",
          "sunrise": 1673562214,
          "sunset": 1673602812
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      }
      ''';

      // 1. Decode the JSON string into a Map
      final Map<String, dynamic> jsonMap = json.decode(jsonString);

      // 2. Use the Weather.fromJson factory to create a Weather object
      final weather = Weather.fromJson(jsonMap);

      // 3. Assert that the object's properties match the JSON data
      expect(weather.city, 'Manila');
      expect(weather.temperature, 28.0);
      expect(weather.description, 'Clouds');
      expect(weather.humidity, 78);
      expect(weather.windSpeed, 1.54);
    });
  });
}
