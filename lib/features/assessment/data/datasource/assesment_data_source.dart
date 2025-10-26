import 'dart:convert';
import 'dart:io';
import 'package:career_compass_flutter/features/assessment/domain/entity/question_answer.dart';
import 'package:career_compass_flutter/features/auth/domain/repositories/token_storage.dart';
import 'package:http/http.dart' as http;
import 'package:career_compass_flutter/features/auth/domain/entity/user.dart';
import '../../../../core/error/failures.dart';
import 'package:flutter/foundation.dart';

class AssessmentRemoteDataSource {
  final TokenStorage tokenStorage;
  final String baseUrl = 'https://career-explorer-sable.vercel.app';
  AssessmentRemoteDataSource({required this.tokenStorage});

  Future<void> submitAssessment(String type, List<QuestionAnswer> answers) async {
    final token = await tokenStorage.getToken();
    if (token == null) {
      throw AuthFailure('No authentication token found');
    }

    final url = Uri.parse('$baseUrl/users/assessment');
    final response = await http.post(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'type': type,
        'data': answers.map((a) => a.toJson()).toList(),
      }),
    );
    print(
        'Request to submit assessment: $type with answers: ${answers.map((a) => a.toJson()).toList()}');
    print(
      'Response code: ${response.statusCode} with body: ${response.body}',
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body);
      if (data['success'] != true) {
        throw ServerFailure('Failed to submit assessment: ${data['message']}');
      }
    } else {
      throw ServerFailure('Network error: ${response.statusCode} - ${response.reasonPhrase}');
    }
  }

  Future<bool> checkDoneAssessment(String type) async {
    final token = await tokenStorage.getToken();
    if (token == null) {
      throw AuthFailure('No authentication token found');
    }

    final url = Uri.parse('$baseUrl/users/assessment?type=$type');
    final response = await http.get(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    print('Checking if assessment is done for type: $type');
    print(
      'Response code: ${response.statusCode} with body: ${response.body}',
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body);

      if (data['success'] != true) {
        throw ServerFailure('Failed to fetch assessment status: ${data['message']}');
      }

      return data['isCompleted'] == true;
    } else {
      throw ServerFailure('Network error: ${response.statusCode} - ${response.reasonPhrase}');
    }
  }

  Future<bool> checkAllAssessment() async {
    final token = await tokenStorage.getToken();
    if (token == null) {
      throw AuthFailure('No authentication token found');
    }

    final url = Uri.parse('$baseUrl/users/all-assessment');
    final response = await http.get(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    print('Checking if all assessments are done');
    print(
      'Response code: ${response.statusCode} with body: ${response.body}',
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body);

      if (data['success'] != true) {
        throw ServerFailure('Failed to fetch assessment status: ${data['message']}');
      }

      return data['allCompleted'] == true;
    } else {
      throw ServerFailure('Network error: ${response.statusCode} - ${response.reasonPhrase}');
    }
  }
}
