import 'dart:convert';
import 'package:admin_doctor_project2/helper/api.dart';
import 'package:admin_doctor_project2/model/delete_user.dart';
import 'package:admin_doctor_project2/model/showuser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../model/alllregesrationmodel.dart';

final mangementaccount = ChangeNotifierProvider<MangementAccountProvider>(
  (ref) => MangementAccountProvider(),
);

class MangementAccountProvider extends ChangeNotifier {
  api_helper api = api_helper();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<User> _data = [];
  List<User> get data => _data;

  String? _currentRole;

  Future<void> fetchUsers({required String role}) async {
    if (_currentRole == role && _data.isNotEmpty) return;

    _isLoading = true;
    notifyListeners();

    try {
      final response = await api.getapi(
        url: "pending-registrations?role=$role",
      );
      if (response.statusCode == 200) {
        final jsonBody = json.decode(response.body);
        final PendingUsersResponse usersResponse =
            PendingUsersResponse.fromJson(jsonBody);
        _data = usersResponse.data ?? [];
        _currentRole = role;
      } else {
        _data = [];
      }
    } catch (e) {
      print('Network/Fetch Error: $e');
      _data = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<ResponseModel> aprove({required int id}) async {
    try {
      final response = await api.postapi(
        url: "approve-registration",
        body: {"id": id},
      );
      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        _data.removeWhere((user) => user.id == id);
        notifyListeners();

        return ResponseModel.fromJson(decoded);
      } else {
        return ResponseModel(
          message: "خطأ في الاستجابة: ${response.statusCode}",
        );
      }
    } catch (e) {
      print('Network/Fetch Error: $e');
      return ResponseModel(message: e.toString());
    }
  }

  Future<ResponseModel> reject({required int id}) async {
    try {
      final response = await api.postapi(
        url: "reject-registration",
        body: {"id": id},
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        _data.removeWhere((user) => user.id == id);
        notifyListeners();
        return ResponseModel.fromJson(decoded);
      } else {
        return ResponseModel(
          message: "خطأ في الاستجابة: ${response.statusCode}",
        );
      }
    } catch (e) {
      print('Network/Fetch Error: $e');
      return ResponseModel(message: e.toString());
    }
  }
}
