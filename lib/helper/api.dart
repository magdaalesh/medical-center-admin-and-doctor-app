import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '/helper/auth.dart';
import 'constants.dart';

auth prefs = auth();

class api_helper {
  Future<Map<String, String>> getHeaders() async {
    final token = await prefs.getToken();

    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Accept": "application/json",
    };

    if (token != null && token.isNotEmpty) {
      headers["Authorization"] = "Bearer $token";
    }

    return headers;
  }

  Future<http.Response> postapi({
    required String url,
    required Map<String, dynamic> body,
  }) async {
    final headers = await getHeaders();

    final response = await http.post(
      Uri.parse("$baseurl$url"),
      headers: headers,
      body: jsonEncode(body),
    );

    return response;
  }

  Future<http.Response> getapi({required String url}) async {
    final headers = await getHeaders();

    final response = await http.get(
      Uri.parse("$baseurl$url"),
      headers: headers,
    );

    return response;
  }

  Future<http.Response> putapi({
    required String url,
    required Map<String, dynamic> body,
  }) async {
    final headers = await getHeaders();

    final response = await http.put(
      Uri.parse("$baseurl$url"),
      headers: headers,
      body: jsonEncode(body),
    );

    return response;
  }

  Future<http.Response> deletapi({required String url, dynamic bodyy}) async {
    final headers = await getHeaders();
    final response = await http.delete(
      Uri.parse("$baseurl$url"),
      headers: headers,
      body: bodyy != null ? jsonEncode(bodyy) : "",
    );

    return response;
  }

  Future<bool> uploadImage({
    required String url,
    required File file,
    String fieldName = 'image',
  }) async {
    final token = await prefs.getToken();
    try {
      final headers = {
        "Accept": "application/json",
        "Authorization": "Bearer $token",
      };

      final uri = Uri.parse("$baseurl$url");
      var request = http.MultipartRequest('POST', uri);

      request.headers.addAll(headers);
      request.files.add(
        await http.MultipartFile.fromPath(fieldName, file.path),
      );

      var response = await request.send();
      final respStr = await response.stream.bytesToString();

      print('Status: ${response.statusCode}');
      print('Response body: $respStr');

      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      print('Error uploading image: $e');
      return false;
    }
  }
}
