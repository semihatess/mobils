import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

class WeatherService {
  static const String _baseUrl = 'https://api.open-meteo.com/v1/forecast';

  Future<Map<String, dynamic>?> getCurrentWeather(
    double lat,
    double lng,
  ) async {
    try {
      final url = Uri.parse(
        '$_baseUrl?latitude=$lat&longitude=$lng&current_weather=true',
      );
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['current_weather'];
      } else {
        return null;
      }
    } catch (e) {
      debugPrint('Hava durumu hatası: $e');
      return null;
    }
  }

  // WMO Weather Code'u Flutter Icon ve Metne çevirir
  static Map<String, dynamic> getWeatherIconAndText(int code, String langCode) {
    // Kodlar: https://open-meteo.com/en/docs#current-weather
    // 0: Açık
    // 1, 2, 3: Parçalı Bulutlu
    // 45, 48: Sisli
    // 51, 53, 55: Çiseleme
    // 61, 63, 65: Yağmurlu
    // 71, 73, 75: Karlı
    // 95, 96, 99: Fırtına

    if (code == 0) {
      return {
        'icon': Icons.wb_sunny,
        'label': langCode == 'en' ? 'Clear Sky' : 'Açık',
        'color': Colors.orangeAccent,
      };
    } else if ([1, 2, 3].contains(code)) {
      return {
        'icon': Icons.wb_cloudy,
        'label': langCode == 'en' ? 'Partly Cloudy' : 'Parçalı Bulutlu',
        'color': Colors.blueGrey,
      };
    } else if ([45, 48].contains(code)) {
      return {
        'icon': Icons.cloud,
        'label': langCode == 'en' ? 'Foggy' : 'Sisli',
        'color': Colors.grey,
      };
    } else if ([51, 53, 55, 61, 63, 65, 80, 81, 82].contains(code)) {
      return {
        'icon': Icons.water_drop,
        'label': langCode == 'en' ? 'Rainy' : 'Yağmurlu',
        'color': Colors.blue,
      };
    } else if ([71, 73, 75, 85, 86].contains(code)) {
      return {
        'icon': Icons.ac_unit,
        'label': langCode == 'en' ? 'Snowy' : 'Karlı',
        'color': Colors.cyan,
      };
    } else if ([95, 96, 99].contains(code)) {
      return {
        'icon': Icons.flash_on,
        'label': langCode == 'en' ? 'Thunderstorm' : 'Fırtınalı',
        'color': Colors.deepPurple,
      };
    } else {
      return {
        'icon': Icons.question_mark,
        'label': langCode == 'en' ? 'Unknown' : 'Bilinmiyor',
        'color': Colors.grey,
      };
    }
  }
}
