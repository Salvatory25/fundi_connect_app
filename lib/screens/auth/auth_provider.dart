// lib/providers/auth_provider.dart
import 'package:flutter/material.dart';

/// A simple ChangeNotifier class to manage the application's authentication state.
/// This allows different parts of the app (like the login and home screens)
/// to react when the user's login status changes.
class AuthProvider extends ChangeNotifier {
  // Placeholder variable to store the login state
  bool _isLoggedIn = false;
  
  // Placeholder variable to store the user's role (for routing to correct dashboard)
  // 'client', 'technician', or 'admin'
  String? _userRole; 

  // --- Getters to access the state ---
  bool get isLoggedIn => _isLoggedIn;
  String? get userRole => _userRole;

  // --- Mock Login and Logout Methods ---

  /// Simulates a successful login and sets the user role.
  void login({required String role}) {
    // In a real app, this would involve API calls, token storage, etc.
    _userRole = role;
    _isLoggedIn = true;
    notifyListeners(); // Tells all listening widgets to rebuild
  }

  /// Simulates a logout action.
  void logout() {
    _userRole = null;
    _isLoggedIn = false;
    notifyListeners(); // Tells all listening widgets to rebuild
  }

  /// Placeholder method to simulate initial authentication check (e.g., checking stored token)
  void checkAuthStatus() {
    // For now, we assume the user is logged out on startup.
    // In a real app, this would check SharedPreferences or secure storage.
    _isLoggedIn = false;
    _userRole = null;
    notifyListeners();
  }
}