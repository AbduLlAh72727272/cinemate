import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  bool _isAuthenticated = false;
  bool _isLoading = false;
  String? _userEmail;
  String? _userName;
  String? _errorMessage;

  // Getters
  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;
  String? get userEmail => _userEmail;
  String? get userName => _userName;
  String? get errorMessage => _errorMessage;

  // Initialize and check if user is already logged in
  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    _isAuthenticated = prefs.getBool('is_authenticated') ?? false;
    _userEmail = prefs.getString('user_email');
    _userName = prefs.getString('user_name');
    notifyListeners();
  }

  // Login method
  Future<bool> login(String email, String password) async {
    _setLoading(true);
    _clearError();

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 2));

      // Simple validation (in real app, use Firebase Auth or backend API)
      if (email.isNotEmpty && password.length >= 6) {
        await _saveUserData(email, _extractNameFromEmail(email));
        _setLoading(false);
        return true;
      } else {
        _setError('Invalid email or password. Password must be at least 6 characters.');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError('Login failed. Please try again.');
      _setLoading(false);
      return false;
    }
  }

  // Sign up method
  Future<bool> signUp(String name, String email, String password) async {
    _setLoading(true);
    _clearError();

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 2));

      // Simple validation
      if (name.isNotEmpty && email.isNotEmpty && password.length >= 6) {
        await _saveUserData(email, name);
        _setLoading(false);
        return true;
      } else {
        _setError('Please fill all fields. Password must be at least 6 characters.');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError('Sign up failed. Please try again.');
      _setLoading(false);
      return false;
    }
  }

  // Forgot password method
  Future<bool> forgotPassword(String email) async {
    _setLoading(true);
    _clearError();

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 2));

      // Simple email validation
      if (email.isNotEmpty && email.contains('@')) {
        _setLoading(false);
        return true;
      } else {
        _setError('Please enter a valid email address.');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError('Failed to send reset email. Please try again.');
      _setLoading(false);
      return false;
    }
  }

  // Logout method
  Future<void> logout() async {
    _isAuthenticated = false;
    _userEmail = null;
    _userName = null;
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    
    notifyListeners();
  }

  // Private helper methods
  Future<void> _saveUserData(String email, String name) async {
    _isAuthenticated = true;
    _userEmail = email;
    _userName = name;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_authenticated', true);
    await prefs.setString('user_email', email);
    await prefs.setString('user_name', name);

    notifyListeners();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _errorMessage = error;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  String _extractNameFromEmail(String email) {
    return email.split('@')[0].replaceAll(RegExp(r'[0-9]'), '').replaceAll('.', ' ');
  }

  // Clear error message
  void clearError() {
    _clearError();
  }
}