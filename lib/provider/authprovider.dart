import 'package:ecommerce/services/authservices.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';


class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  String? _token;
  UserModel? _user;
  bool _isLoading = false;
  String? _errorMessage;


  String? get token => _token;
  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isLoggedIn => _token != null;

 
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners(); 

    final result = await _authService.login(email, password);

    if (result['success']) {
      _token = result['data']['token'];
      _user = UserModel.fromJson(result['data']['user']);

      // Token ko phone mein save karo taake app band karne pe bhi login rahe
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', _token!);

      _isLoading = false;
      notifyListeners();
      return true;
    } else {
      _errorMessage = result['message'];
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> signup(String name, String email, String password, String role) async {
  _isLoading = true;
  _errorMessage = null;
  notifyListeners();

  final result = await _authService.signup(name, email, password, role);

  if (result['success']) {
    _token = result['data']['token'];
    _user = UserModel.fromJson(result['data']['user']);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', _token!);

    _isLoading = false;
    notifyListeners();
    return true;
  } else {
    _errorMessage = result['message'];
    _isLoading = false;
    notifyListeners();
    return false;
  }
}

  // ✅ App start hote hi check karo ke pehle se login hai ya nahi
  Future<void> tryAutoLogin() async {
    final prefs = await SharedPreferences.getInstance();
    final savedToken = prefs.getString('token');
    if (savedToken != null) {
      _token = savedToken;
      notifyListeners();
    }
  }

  // ✅ Logout
  Future<void> logout() async {
    _token = null;
    _user = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    notifyListeners();
  }
}