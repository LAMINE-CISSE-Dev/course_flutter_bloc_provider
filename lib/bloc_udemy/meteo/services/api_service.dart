import 'dart:convert';

import 'package:course_widget/bloc_udemy/meteo/model/weather_model.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

class ApiService {
  final Position position;
  const ApiService({required this.position});

  // créer la requête URL
  Uri urlRequest() {
    const apiKey = "9f3672ad80994808a5b13056252007";
    const baseUrl = "https://api.weatherapi.com/v1/forecast.json";
    const days = "5";
    const lang = "fr";
    String q = "${position.latitude}, ${position.longitude}";

    String urlString = "$baseUrl?key=$apiKey&q=$q&lang=$lang&days=$days";

    return Uri.parse(urlString);
  }

  Future<Weather> callAPI() async {
    final result = await http.get(urlRequest());
    final body = json.decode(utf8.decode(result.bodyBytes));
    return Weather.fromJson(body);
  }
}
