import 'dart:convert';
import 'package:http/http.dart' as http;

Future<List<String>> fetchWeatherByCityId(String cityId, String apiKey) async {
  final url = 'https://api.openweathermap.org/data/2.5/weather?q=$cityId&appid=$apiKey';
  final response = await http.get(Uri.parse(url));

  if (response.statusCode == 200) {
    final Map<String, dynamic> data = json.decode(response.body);
    final List<String> weatherDetails = [
      '${data['name']}',
      '${data['main']['temp']}',
      '${data['weather'][0]['description']}',
      '${data['dt']}',
      '${data['timezone']}',
      '${data['weather'][0]['icon']}',
      data['rain'] != null ? '${data['rain']['1h']}' : '0',
      '${data['wind']['speed']}km/h',
      '${data['main']['humidity']}%',
    ];
    return weatherDetails;
  } else {
    throw Exception('Failed to load weather data');
  }
}