import 'dart:convert';

import 'package:admin_doctor_project2/helper/api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../model/user_model.dart';

final selectedAccountProvider = StateProvider<String?>((ref) => null);
final Signupfun = ChangeNotifierProvider<signup_provider>((ref) {
  return signup_provider();
});

class signup_provider extends ChangeNotifier {
  final Map<String, bool> _visibilityStates = {
    'password': false,
    'confirmPassword': false,
  };
  var userdata;
  bool isVisible(String field) => _visibilityStates[field] ?? false;
  IconData getIcon(String field) =>
      isVisible(field) ? Icons.visibility : Icons.visibility_off;

  void toggleVisibility(String field) {
    _visibilityStates[field] = !(_visibilityStates[field] ?? false);
    notifyListeners();
  }

  api_helper api = api_helper();

Future<UserResponse?> sign_up({
  required String name,
  required String email,
  required String phone,
  required String password,
  required String configpassword,
  required String role,
  int? clincsid, // نوعه int لأن عندك selectedClinicProvider بيرجع int
}) async {
  try {
    final body = {
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
      'password_confirmation': configpassword,
      'role': role,
    };

    if (role.toLowerCase() == "doctor" && clincsid != null) {
      body['clinic_id'] = clincsid.toString();
    }

    final response = await api.postapi(
      url: "request-registration",
      body: body,
    );

    final responseData = jsonDecode(response.body);
    print('Signup Response: $responseData');

    if (response.statusCode == 200 && responseData['status'] == 1) {
      userdata = UserResponse.fromJson(responseData);
    } else {
      userdata = UserResponse(
        status: responseData['status'] ?? 0,
        data: UserData.empty(),
        message: responseData['message'] ?? 'Unknown error',
      );
    }

    notifyListeners();
    return userdata;
  } catch (e) {
    print("Error during register: $e");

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
