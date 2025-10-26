import 'package:career_compass_flutter/features/jobs/domain/entity/course.dart';

class Job {
  const Job({
    required this.id,
    required this.title,
    required this.employerName,
    required this.employerLogo,
    required this.jobLink,
    required this.jobType,
    required this.summary,
    required this.qualifications,
    required this.responsibilities,
    required this.recommendedCourses,
  });

  final String id;
  final String title;
  final String employerName;
  final String? employerLogo;
  final String jobLink;
  final String jobType;
  final String summary;
  final String? qualifications; // changed to String?
  final String? responsibilities; // changed to String?
  final List<Course> recommendedCourses;

  factory Job.fromJson(Map<String, dynamic> json) {
    final List<dynamic>? qualificationsList = json['qualifications'];
    final List<dynamic>? responsibilitiesList = json['responsibilities'];

    return Job(
      id: json['id'] as String,
      title: json['title'] as String,
      employerName: json['employerName'] as String,
      employerLogo: json['employerLogo'] as String?,
      jobLink: json['jobLink'] as String,
      jobType: json['jobType'] as String,
      summary: json['summary'] as String,
      qualifications: (qualificationsList != null && qualificationsList.isNotEmpty)
          ? qualificationsList.first as String
          : null,
      responsibilities: (responsibilitiesList != null && responsibilitiesList.isNotEmpty)
          ? responsibilitiesList.first as String
          : null,
      recommendedCourses: (json['recommendedCourses'] as List<dynamic>?)
              ?.map((course) => Course.fromJson(course))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'employerName': employerName,
      'employerLogo': employerLogo,
      'jobLink': jobLink,
      'jobType': jobType,
      'summary': summary,
      'qualifications': qualifications,
      'responsibilities': responsibilities,
      'recommendedCourses': recommendedCourses.map((course) => course.toJson()).toList(),
    };
  }
}
