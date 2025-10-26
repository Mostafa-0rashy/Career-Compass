import 'dart:convert';
import 'package:career_compass_flutter/features/auth/domain/repositories/token_storage.dart';
import 'package:career_compass_flutter/features/jobs/domain/entity/job.dart';
import 'package:career_compass_flutter/features/jobs/domain/entity/potential_job.dart';
import 'package:http/http.dart' as http;
import '../../../../core/error/failures.dart';

class JobRemoteDataSource {
  final String baseUrl = 'https://career-explorer-sable.vercel.app';
  final TokenStorage tokenStorage;

  JobRemoteDataSource({required this.tokenStorage});

  Future<List<Job>> fetchJobs() async {
    final token = await tokenStorage.getToken();

    if (token == null) {
      throw AuthFailure('No authentication token found');
    }

    final url = Uri.parse('$baseUrl/users/job-recommendations');
    final response = await http.get(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    print('Checking if assessment is done for type:');
    print('Response code: ${response.statusCode} with body: ${response.body}');

    if (response.statusCode == 200 || response.statusCode == 201) {
      final Map<String, dynamic> data = jsonDecode(response.body);

      if (data['success'] != true) {
        throw ServerFailure('Failed to fetch job data: ${data['message'] ?? "Unknown error"}');
      }

      // Assuming the jobs come in a list under 'jobRecommendations'
      final List<dynamic> jobList = data['jobRecommendations'];

      return jobList.map((json) => Job.fromJson(json as Map<String, dynamic>)).toList();
    } else {
      throw ServerFailure('Network error: ${response.statusCode} - ${response.reasonPhrase}');
    }
  }

  Future<List<PotentialJob>> fetchPotentialJob() async {
    final token = await tokenStorage.getToken();

    if (token == null) {
      throw AuthFailure('No authentication token found');
    }

    final url = Uri.parse('$baseUrl/users//career-path-recommendations');
    final response = await http.get(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );
    print('Checking potential jobs');
    print('Response code: ${response.statusCode} with body: ${response.body}');
    if (response.statusCode == 200 || response.statusCode == 201) {
      final Map<String, dynamic> data = jsonDecode(response.body);

      if (data['success'] != true) {
        throw ServerFailure(
            'Failed to fetch potential job data: ${data['message'] ?? "Unknown error"}');
      }

      final List<dynamic> potentialJobList = data['careerPathRecommendations'];

      return potentialJobList
          .map((json) => PotentialJob.fromJson(json as Map<String, dynamic>))
          .toList();
    } else {
      throw ServerFailure('Network error: ${response.statusCode} - ${response.reasonPhrase}');
    }
  }
}
