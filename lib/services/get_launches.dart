import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/launch_data.dart';

class LaunchService {
  /// ✅ جلب الإطلاقات الماضية من v5 API
  static Future<List<Launch>> fetchPastLaunches() async {
    final url = Uri.parse('https://api.spacexdata.com/v5/launches/past');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List launchesJson = jsonDecode(response.body);
      return launchesJson.map((json) => Launch.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load past launches');
    }
  }

  /// ✅ جلب الإطلاقات القادمة من v5 API
  static Future<List<Launch>> fetchUpcomingLaunches() async {
    final url = Uri.parse('https://api.spacexdata.com/v5/launches/upcoming');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List launchesJson = jsonDecode(response.body);
      return launchesJson.map((json) => Launch.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load upcoming launches');
    }
  }
}
