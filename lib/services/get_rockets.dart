import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/rocket_data.dart';

class RocketService {
  static Future<List<Rocket>> fetchRockets() async {
    final url = Uri.parse('https://api.spacexdata.com/v4/rockets');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List rocketsJson = jsonDecode(response.body);
      return rocketsJson.map((json) => Rocket.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load rockets');
    }
  }

  static Future<Rocket> fetchRocketById(String id) async {
    final url = Uri.parse('https://api.spacexdata.com/v4/rockets/$id');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final rocketJson = jsonDecode(response.body);
      return Rocket.fromJson(rocketJson);
    } else {
      throw Exception('Failed to load rocket details');
    }
  }
}
