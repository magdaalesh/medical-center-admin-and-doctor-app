import 'dart:convert';

import 'package:admin_doctor_project2/helper/api.dart';

import '../model/user_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final resetproviderfun = ChangeNotifierProvider<reset_provider>((ref) {
  return reset_provider();
});

class reset_provider extends ChangeNotifier {
  final Map<String, bool> _visibilityStates = {
    'password': false,
    'confirmPassword': false,
  };

  bool isVisible(String field) => _visibilityStates[field] ?? false;
  IconData getIcon(String field) =>
      isVisible(field) ? Icons.visibility : Icons.visibility_off;

  void toggleVisibility(String field) {
    _visibilityStates[field] = !(_visibilityStates[field] ?? false);
    notifyListeners();
  }

  veryfycode? vercode;
  api_helper api = api_helper();
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<veryfycode?> resetpassword({
    required var code,
    required String password,
    required String config,
  }) async {
    _setLoading(true);

    try {
      final response = await api.postapi(
        url: "password/reset",
        body: {
          'password': password,
          'code': code,
          'password_confirmation': config,
        },
      );

      final responseData = jsonDecode(response.body);

      if (response.statusCode == 200 && responseData['status'] == 1) {
        vercode = veryfycode.fromJson(responseData);

        print('reset password succes: ${responseData['message']}');
      } else {
        vercode = veryfycode(
          State: responseData['status'] ?? 0,
          data: UserData.empty(),
          mass: responseData['message'] ?? 'Unknown error',
        );
        print('reset password Error: ${responseData['message']}');
      }
      return vercode;
    } catch (e) {
      print("Error during reset password: $e");
      vercode = veryfycode(
        State: 0,
        data: UserData.empty(),
        mass: "Connection error or API call failed.",
      );
      return vercode;
    } finally {
      _setLoading(false);
    }
  }
}
