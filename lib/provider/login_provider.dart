import 'dart:convert';

import 'package:admin_doctor_project2/helper/auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../helper/api.dart';
import '../model/user_model.dart';

final selectedAccountProvider = StateProvider<String?>((ref) => null);
final loginfun = ChangeNotifierProvider<LoginProvider>(
  (ref) => LoginProvider(),
);

class LoginProvider extends ChangeNotifier {
  bool _isPasswordVisible = false;
  bool get isPasswordVisible => _isPasswordVisible;
  api_helper api = api_helper();
  UserResponse? userdata;

  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  IconData get passwordIcon {
    return _isPasswordVisible ? Icons.visibility_off : Icons.visibility;
  }

  Future<UserResponse?> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await api.postapi(
        url: "login",
        body: {'email': email, 'password': password},
      );

      print("Response status: ${response.statusCode}");
      print("Response body: ${response.body}");

      final Map<String, dynamic> responseData = jsonDecode(response.body);

      if (response.statusCode == 200) {
        userdata = UserResponse.fromJson(responseData);

        String? token = responseData['data']['token'];
        if (token != null) {
          await prefs.saveToken(token);
          print(token);
        } else {
          print('Warning: Login successful but token is null or not found.');
        }
        notifyListeners();
        return userdata;
      } else {
        userdata = UserResponse(
          status: responseData['status'] ?? 0,
          data: UserData.empty(),
          message: responseData['message'] ?? 'Unknown error',
        );
        notifyListeners();
        return userdata;
      }
    } catch (e) {
      print("Error during login: $e");

      userdata = UserResponse(
        status: 0,
        data: UserData.empty(),
        message: {'error': e.toString()},
      );
      notifyListeners();
      return userdata;
    }
  }
}
