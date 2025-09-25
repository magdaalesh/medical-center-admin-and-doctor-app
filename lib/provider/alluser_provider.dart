import 'dart:convert';

import 'package:admin_doctor_project2/helper/api.dart';
import 'package:admin_doctor_project2/model/showuser.dart';
import 'package:admin_doctor_project2/provider/enter_email_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../model/delete_user.dart';

final alluserprovider = ChangeNotifierProvider<AlluserProvider>(
  (ref) => AlluserProvider(),
);

class AlluserProvider extends ChangeNotifier {
  api_helper api = api_helper();

  Future<showalluser?> showuser({required role}) async {
    try {
      final response = await api.getapi(url: "admin/users?role=$role");
      if (response.statusCode == 200) {
        final jsonBody = json.decode(response.body);
        return showalluser.fromJson(jsonBody);
      }
    } catch (e) {
      print('Network/Fetch Error: $e');
      return null;
    } finally {
      notifyListeners();
    }
  }

 Future<ResponseModel> deleteuser({required var user_id, required String role }) async {
    

    try {
      final response = await api.deletapi(
        url: "users",
        bodyy: {"user_id": user_id,
        "role":role,},
      );
      final decoded = jsonDecode(response.body);

      if (response.statusCode == 200 && decoded['status'] == 1) {
        return ResponseModel(
          status: 1, 
          message: decoded['message'] ?? 'Deleted successfully',
        );
      } else {
        return ResponseModel(
          status: 0,
          message: decoded['message'] ?? 'Failed to delete',
        );
      }
    } catch (e) {
      return ResponseModel(status: 0, message: "Network error: $e");
    } finally {
     
      notifyListeners();
    }
  }

}
