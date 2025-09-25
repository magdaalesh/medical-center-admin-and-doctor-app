import 'dart:convert';
import 'dart:io';
import 'package:admin_doctor_project2/helper/api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart';

import '../model/medicalrecord_model.dart';
import '../model/patientcount.dart';
import '../model/schedularmodel.dart';
import '../model/user_model.dart';

final homepagefun = ChangeNotifierProvider((ref) => Homepageprovider());
api_helper api = api_helper();

class Homepageprovider extends ChangeNotifier {
  int patientCount = -1;
  bool isLoading = false;
  String errorMessage = "";

  Future<void> patientcountperday() async {
    isLoading = true;
    notifyListeners();

    try {
      final response = await api.getapi(url: "doctor/today-patients-count");

      if (response.statusCode == 200) {
        final decode = jsonDecode(response.body);
        final data = CountResponse.fromJson(decode);

        patientCount = data.data.count;
        errorMessage = "";
      } else {
        errorMessage = "خطأ بالكود ${response.statusCode}";
      }
    } catch (e) {
      errorMessage = "Network/Fetch Error: $e";
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  List<DayAppointments> data = [];

  Future<void> getDoctorAppointments() async {
    isLoading = true;
    notifyListeners();

    try {
      final response = await api_helper().getapi(url: "my-appointments");

      debugPrint("status: ${response.statusCode}");
      debugPrint("response.body: ${response.body}");

      if (response.statusCode == 200) {
        final decode = jsonDecode(response.body);

        if (decode['data'] != null && decode['data'] is List) {
          data = List<DayAppointments>.from(
            (decode['data'] as List).map((x) => DayAppointments.fromJson(x)),
          );
        } else {
          data = [];
        }
      } else {
        data = [];
      }
    } catch (e) {
      debugPrint("error network: $e");
      data = [];
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<veryfycode> logout() async {
    try {
      final response = await api.getapi(url: "logout");

      final decoded = jsonDecode(response.body);
      if (response.statusCode == 200) {
        prefs.removeToken();
        return veryfycode.fromJson(decoded);
      } else {
        return veryfycode.fromJson(decoded);
      }
    } catch (e) {
      return veryfycode(State: 0, mass: "you should login first", data: null);
    }
  }
}
