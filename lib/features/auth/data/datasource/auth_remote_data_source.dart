import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:career_compass_flutter/features/auth/domain/entity/user.dart';

import '../../domain/repositories/token_storage.dart';
import '../../../../core/error/failures.dart';
import 'package:flutter/foundation.dart';

class AuthRemoteDataSource {
  final TokenStorage tokenStorage;
  final String baseUrl = 'https://career-explorer-sable.vercel.app';
  AuthRemoteDataSource({required this.tokenStorage});
  final HttpClient client = HttpClient();

  Future<void> signIn(String email, String password) async {
    final url = Uri.parse('$baseUrl/users/login');
    try {
      final response = await http.post(
        url,
        headers: {
          'accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({'email': email, 'password': password}),
      );

      print('Signing in user with email: $email');

      print(
        'Response code: ${response.statusCode} with body: ${response.body}',
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        if (data['token'] is String) {
          tokenStorage.saveToken(data['token']);
        } else {
          throw AuthFailure('Invalid response format: "token" not found or not a string');
        }
      } else {
        throw AuthFailure('Network error: ${response.statusCode} - ${response.reasonPhrase} ');
      }
    } catch (e) {
      throw AuthFailure('Network error: ${e.toString()}');
    }
  }

  Future<void> signUp(String email, String password,
      {String? major,
      String? yearOfStudy,
      String? collegeName,
      int? expectedGradYear,
      double? gpa,
      List<String>? careerInterests,
      List<String>? currentSkills,
      String? countryCode}) async {
    final url = Uri.parse('$baseUrl/users/');

    try {
      final response = await http.post(
        url,
        headers: {
          'accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'email': email,
          'password': password,
          'major': major,
          'yearOfStudy': yearOfStudy,
          'collegeName': collegeName,
          'expectedGradYear': expectedGradYear,
          'gpa': gpa,
          'careerInterests': careerInterests,
          'currentSkills': currentSkills,
          'country': countryCode,
        }),
      );

      print('Signing up user with email: $email');

      print(
        'Response code: ${response.statusCode} with body: ${response.body}',
      );
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        if (data['token'] is String) {
          tokenStorage.saveToken(data['token']);
        } else {
          throw AuthFailure('Invalid response format: "token" not found or not a string');
        }
      } else {
        throw AuthFailure('Network error: ${response.statusCode} - ${response.reasonPhrase} ');
      }
    } catch (e) {
      throw AuthFailure('Network error: ${e.toString()}');
    }
  }

  Future<String> sendVerificationCode(String email) async {
    final url = Uri.parse('$baseUrl/users/verify');

    try {
      final response = await http.post(
        url,
        headers: {
          'accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({'email': email}),
      );

      print('Sending verification code to $email');

      print(
        'Response code: ${response.statusCode} with body: ${response.body}',
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        if (data['code'] is String) {
          return data['code'];
        } else {
          throw Exception('Invalid response format: "code" not found or not a string');
        }
      } else {
        throw Exception('Network error: ${response.statusCode} - ${response.reasonPhrase} ');
      }
    } catch (e) {
      throw Exception('Network error: ${e.toString()}');
    }
  }

  Future<String?> getAuthToken() async => await tokenStorage.getToken();

  Future<void> deleteAuthToken() async => await tokenStorage.deleteToken();
  Future<void> logout() async {
    await deleteAuthToken();
  }
}
