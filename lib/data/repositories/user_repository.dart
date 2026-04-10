import '../models/user_model.dart';
import '../services/api_service.dart';

class UserRepository {
  final ApiService _apiService = ApiService();

  /// 🌙 Summon users from celestial realm
  Future<List<User>> getUsers() async {
    try {
      final users = await _apiService.fetchUsers();
      print("🏛️ Repository: Retrieved ${users.length} celestial beings");
      return users;
    } catch (e) {
      print("🏛️ Repository error: $e");
      rethrow; // Pass to provider for handling
    }
  }
}