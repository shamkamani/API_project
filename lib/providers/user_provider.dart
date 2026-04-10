import 'package:flutter/material.dart';
import '../data/models/user_model.dart';
import '../data/repositories/user_repository.dart';
import '../core/utils/error_handler.dart';

class UserProvider extends ChangeNotifier {
  final UserRepository _repo = UserRepository();

  List<User> _users = [];
  List<User> _filteredUsers = [];
  bool _isLoading = false;
  String _error = "";

  bool _hasFetched = false;

  List<User> get users => _filteredUsers;
  bool get isLoading => _isLoading;
  String get error => _error;
  int get totalUsers => _users.length;
  int get filteredCount => _filteredUsers.length;

  UserProvider() {
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    if (_isLoading) return;

    _isLoading = true;
    _error = "";
    notifyListeners();

    try {
      print("🌙 Searching User...");
      _users = await _repo.getUsers();
      _filteredUsers = List.from(_users); // Defensive copy
      _hasFetched = true;
      debugPrint("Users loaded: ${_users.length}");
    } catch (e) {
      _error = ErrorHandler.getMessage(e);
      print("❌ Search failed: $e");
    }

    _isLoading = false;
    notifyListeners();
  }

  void searchUsers(String query) {
    if (query.isEmpty) {
      _filteredUsers = List.from(_users);
    } else {
      _filteredUsers = _users
          .where(
            (user) =>
                user.name.toLowerCase().contains(query.toLowerCase()) ||
                user.email.toLowerCase().contains(query.toLowerCase()) ||
                user.address.city.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    }
    notifyListeners();
  }

  void clearSearch() {
    _filteredUsers = List.from(_users);
    notifyListeners();
  }

  bool get hasData => _hasFetched && _users.isNotEmpty;
}
