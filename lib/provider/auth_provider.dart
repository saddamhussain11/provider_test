import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AuthProvider with ChangeNotifier {
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future login(String email, String password) async {
    try {
      setLoading(true);

      final response = await http.post(
        Uri.parse('https://fakestoreapi.com/auth/login'),
        body: {'username': email, 'password': password},
      );

      print("Status Code: ${response.statusCode}");

      if (response.statusCode == 200) {
        print('Login Successfully');
        return true;
      } else {
        print('Login Failed');
        return false;
      }
    } catch (e) {
      print('Error: $e');
      return false;
    } finally {
      setLoading(false);
    }
  }
}
