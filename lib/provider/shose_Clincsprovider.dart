import 'dart:convert';
import 'package:admin_doctor_project2/helper/api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/shooseclincsmodel.dart';

final selectedClinicProvider = StateProvider<int?>((ref) => null);

final selectClincsProvider = ChangeNotifierProvider<ShoseClincsProvider>(
  (ref) => ShoseClincsProvider(),
);

class ShoseClincsProvider extends ChangeNotifier {
  api_helper api = api_helper();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<Shooseclincsmodel> _clinics = [];
  List<Shooseclincsmodel> get clinics => _clinics;


  Future<void> fetchAllClinics() async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await api.getapi(url: "clinics");

      if (response.statusCode == 200) {
        final jsonBody = json.decode(response.body);
        final dataList = jsonBody['data'] as List<dynamic>? ?? [];

        _clinics = dataList
            .map((clinicJson) => Shooseclincsmodel.fromJson(clinicJson))
            .toList();
      } else {
        _clinics = [];
        print("Error: ${response.statusCode}");
      }
    } catch (e) {
      print('Network/Fetch Error: $e');
      _clinics = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
