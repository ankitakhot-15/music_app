import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:music_library_app/constants/app_strings.dart';

class NetworkUtils {
  static const String baseUrl = AppStrings.appbaseUrl;
  static Future<bool> hasInternet() async {
    try {
      final result = await InternetAddress.lookup('example.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    }
  }

  static Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, String>? queryParams,
  }) async {
    final connected = await hasInternet();
    if (!connected) throw Exception('No internet connection');
    final uri = Uri.parse(
      '$baseUrl/$endpoint',
    ).replace(queryParameters: queryParams);
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return json.decode(response.body) as Map<String, dynamic>;
    } else {
      throw Exception('Failed to fetch data: ${response.statusCode}');
    }
  }
}
