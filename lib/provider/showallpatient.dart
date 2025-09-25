import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../helper/api.dart';
import '../model/showallpatient.dart'; // هون عندك PatientResponse و Patient

final sowprovider = ChangeNotifierProvider<PatientProvider>(
  (ref) => PatientProvider(),
);

class PatientProvider with ChangeNotifier {
  final api = api_helper();

  bool loading = false;
  List<Patient> patients = [];
  String? error;

  Future<void> fetchPatients() async {
    loading = true;
    error = null;
    notifyListeners();

    try {
      final response = await api.getapi(url: "doctor/medical-records");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final patientResponse = PatientResponse.fromJson(data);

        patients = patientResponse.data;
      } else {
        error = "faild load patient : ${response.statusCode}";
      }
    } catch (e) {
      error = e.toString();
    }

    loading = false;
    notifyListeners();
  }
}
