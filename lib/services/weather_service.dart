import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  final String apiKey = '13ce957e385ebffeb3a35afff3190cf1';
  Future<Weather> fetchWeather(String city) async {
    try {
      final response = await http.get(
        Uri.parse(
          'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric',
        ),
      );

      if (response.statusCode == 200) {
        print('Respuesta de la API: ${response.body}');
        return Weather.fromJson(jsonDecode(response.body));
      } else {
        print('Error de API: ${response.body}');
        throw Exception('No se encontró la ciudad');
      }
    } catch (e, stacktrace) {
      print('Error al obtener o parsear el clima: $e');
      print(stacktrace);
      throw Exception('No se encontró la ciudad');
    }
  }
}
