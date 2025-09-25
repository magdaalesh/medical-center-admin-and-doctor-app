import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '/helper/api.dart';

import '../model/user_model.dart';

api_helper api = api_helper();
final enteremail = ChangeNotifierProvider<enteremailprovider>(
  (ref) => enteremailprovider(),
);

class enteremailprovider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  veryfycode? vercode;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<veryfycode?> forgetpassword({required String email}) async {
    _setLoading(true);

    try {
      final response = await api.postapi(
        url: "password/email",
        body: {'email': email},
      );
      final responseData = jsonDecode(response.body);

      if (response.statusCode == 200 && responseData['status'] == 1) {
        vercode = veryfycode.fromJson(responseData);
        print('Resend Code Success: ${responseData['message']}');
      } else {
        vercode = veryfycode(
          State: responseData['status'] ?? 0,
          data: UserData.empty(),
          mass: responseData['message'] ?? 'Unknown error',
        );
        print('Verify Code Error: ${responseData['message']}');
      }
      return vercode;
    } catch (e) {
      print("Error during resend code: $e");
      return veryfycode(
        State: 0,
        data: UserData.empty(),
        mass: "Connection error or resend failed.",
      );
    } finally {
      _setLoading(false);
    }
  }
}
