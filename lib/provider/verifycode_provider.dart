import 'dart:convert';
import 'package:flutter/material.dart';
import '/helper/api.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/user_model.dart';

api_helper api = api_helper();
final verifycodeprovid = ChangeNotifierProvider<verifycodeprovider>(
  (ref) => verifycodeprovider(),
);

class verifycodeprovider extends ChangeNotifier {
  veryfycode? vercode;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<veryfycode?> resendCode({required String email}) async {
    _setLoading(true);

    try {
      final response = await api.postapi(
        url: "password/resend",
        body: {'email': email},
      );
      final responseData = jsonDecode(response.body);

      if (response.statusCode == 200 && responseData['status'] == 1) {
        print('Resend Code Success: ${responseData['message']}');

        return veryfycode(
          State: 1,
          data: UserData.empty(),
          mass: responseData['message'],
        );
      } else {
        print('Resend Code Error: ${responseData['message']}');
        return veryfycode(
          State: 0,
          data: UserData.empty(),
          mass: responseData['message'] ?? 'Unknown resend error',
        );
      }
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

  Future<veryfycode?> checkcode({
    required var code,
    required String email,
  }) async {
    _setLoading(true);

    try {
      final response = await api.postapi(
        url: "password/check/code",
        body: {'email': email, 'code': code},
      );

      final responseData = jsonDecode(response.body);

      if (response.statusCode == 200 && responseData['status'] == 1) {
        vercode = veryfycode.fromJson(responseData);

        print('Verify Code Success: ${responseData['message']}');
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
      print("Error during verify code: $e");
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
