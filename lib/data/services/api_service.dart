import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/api_constants.dart';
import '../models/user_model.dart';
class ApiService {
  static const Duration _timeout = Duration(seconds: 10);
  Future<List<User>> fetchUsers() async {
    try {
      final url = Uri.parse(ApiConstants.usersUrl);
      
      final response = await http
          .get(url, headers: {'Content-Type': 'application/json'})
          .timeout(_timeout);

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        return data.map((json) => User.fromJson(json)).toList();
      } else {
        throw ApiException("Server error: ${response.statusCode}");
      }
    } catch (e) {
      throw ApiException("Failed to connect to celestial realm: $e");
    }
  }
}
class ApiException implements Exception {
  final String message;
  ApiException(this.message);
  
  @override
  String toString() => message;
}