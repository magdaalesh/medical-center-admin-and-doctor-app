import 'dart:convert';
import 'dart:io';
import 'package:admin_doctor_project2/helper/api.dart';
import 'package:admin_doctor_project2/model/delete_user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../helper/constants.dart';
import '../model/section_data.dart';

final sectionfun = ChangeNotifierProvider<sectionprovider>(
  (ref) => sectionprovider(),
);

class sectionprovider extends ChangeNotifier {
  final api_helper api = api_helper();

  List<Department> _departments = [];
  List<Department> get departments => _departments;

  List<Department> _department = [];
  List<Department> get department => _department;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  /// Fetch all departments
  Future<void> fetchData() async {
    if (_isLoading) return;

    _isLoading = true;
    notifyListeners();

    try {
      final response = await api.getapi(url: 'departments');
      print('🏷 Status code: ${response.statusCode}');
      print('📦 Raw response: ${response.body}');

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        // تحقق من المفتاح الصحيح في JSON
        if (decoded.containsKey('data')) {
          final List<dynamic> rawList = decoded['data'];
          _departments = rawList.map((e) => Department.fromJson(e)).toList();
        } else if (decoded.containsKey('departments')) {
          final List<dynamic> rawList = decoded['departments'];
          _departments = rawList.map((e) => Department.fromJson(e)).toList();
        } else {
          _departments = [];
          print('⚠️ Key for departments not found in response.');
        }

        // DEBUG: بيانات وهمية إذا كانت فارغة
        if (_departments.isEmpty) {
          _departments = [
            Department(id: 1, name: "قسم تجريبي"),
            Department(id: 2, name: "قسم تجريبي 2"),
          ];
          print('⚠️ Using dummy departments for UI testing.');
        }
      } else {
        _departments = [];
        print('❌ Error: HTTP ${response.statusCode}');
      }
    } catch (e) {
      _departments = [];
      print('❌ Network/Fetch Error: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Fetch clinics for a department
  Future<void> fetchclincs({required var id}) async {
    if (_isLoading) return;

    _isLoading = true;
    notifyListeners();

    try {
      final response = await api.getapi(url: 'departments/$id/clinics');
      print('🏷 Clinics status code: ${response.statusCode}');
      print('📦 Clinics raw response: ${response.body}');

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        // تحقق من نوع البيانات قبل الـ parsing
        List<dynamic> rawList = [];
        if (decoded is List) {
          rawList = decoded;
        } else if (decoded.containsKey('data')) {
          rawList = decoded['data'];
        } else if (decoded.containsKey('clinics')) {
          rawList = decoded['clinics'];
        }

        _department = rawList.map((e) => Department.fromJson(e)).toList();

        if (_department.isEmpty) {
          _department = [];
          print('⚠️ Using dummy clinics for UI testing.');
        }
      } else {
        _department = [];
        print('❌ Error: HTTP ${response.statusCode}');
      }
    } catch (e) {
      _department = [];
      print('❌ Network/Fetch Error: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Delete clinic
  Future<ResponseModel> deleteclincs({required var clinic_id}) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await api.deletapi(
        url: "clinics",
        bodyy: {"clinic_id": clinic_id},
      );
      final decoded = jsonDecode(response.body);

      if (response.statusCode == 200 && decoded['status'] == 1) {
        return ResponseModel(
          status: 1, // نضيف status هنا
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
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addClinc({
    required String name,
    required int sectionId,
    File? image,
  }) async {
    try {
      final uri = Uri.parse("${baseurl}clinics");
      var request = http.MultipartRequest('POST', uri);

      final headers = await api.getHeaders();
      request.headers.addAll(headers);

      request.fields['name'] = name;
      request.fields['department_id'] = sectionId.toString();
      request.fields['description'] = "";

      if (image != null) {
        request.files.add(
          await http.MultipartFile.fromPath('image', image.path),
        );
      }

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 201 || response.statusCode == 200) {
        debugPrint("Clinic added successfully: ${response.body}");

        await fetchclincs(id: sectionId);
      } else {
        debugPrint("Failed to add clinic: ${response.statusCode}");
        debugPrint("Response body: ${response.body}");
      }
    } catch (e) {
      debugPrint("Error adding clinic: $e");
    }
  }

  Future<bool> adddepartement({required String name, File? image}) async {
    try {
      final uri = Uri.parse("${baseurl}departments");
      var request = http.MultipartRequest('POST', uri);

      final headers = await api.getHeaders();
      request.headers.addAll(headers);

      request.fields['name'] = name;
      request.fields['description'] = "";

      if (image != null) {
        request.files.add(
          await http.MultipartFile.fromPath('image', image.path),
        );
      }

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 201 || response.statusCode == 200) {
        debugPrint("departement added successfully: ${response.body}");
        return true;
      } else {
        debugPrint("Failed to add departement: ${response.statusCode}");
        debugPrint("Response body: ${response.body}");
        return false;
      }
    } catch (e) {
      debugPrint("Error adding departement: $e");
      return false;
    }
  }
}
