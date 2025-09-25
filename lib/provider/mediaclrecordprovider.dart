import 'dart:convert';
import 'dart:io';
import 'package:admin_doctor_project2/helper/api.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../model/medicalrecord_model.dart';

final MedicalRecordProvider = ChangeNotifierProvider<MediaclrecordProvider>(
  (ref) => MediaclrecordProvider(),
);

class MediaclrecordProvider extends ChangeNotifier {
  MedicalRecordData data = MedicalRecordData.empty();
  bool isLoading = false;
  api_helper api = api_helper();

  
  Future<void> getPatientRecord({required int id}) async {
    isLoading = true;
    notifyListeners();
    try {
      final response = await api.getapi(
        url: "doctor/patients/$id/medical-record",
      );
      debugPrint("Status code: ${response.statusCode}");
      if (response.statusCode == 200) {
        final decode = jsonDecode(response.body);
        data = MedicalRecordData.fromJson(decode['data']);
      } else {
        data = MedicalRecordData.empty();
      }
    } catch (e) {
      debugPrint("Error fetching record: $e");
      data = MedicalRecordData.empty();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }



}
