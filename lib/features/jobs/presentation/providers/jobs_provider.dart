import 'package:career_compass_flutter/features/jobs/domain/entity/course.dart';
import 'package:career_compass_flutter/features/jobs/domain/entity/potential_job.dart';
import 'package:career_compass_flutter/features/jobs/domain/usecase/get_jobs.dart';
import 'package:career_compass_flutter/features/jobs/domain/usecase/get_potential_job.dart';
import 'package:flutter/material.dart';
import 'package:career_compass_flutter/features/jobs/domain/entity/job.dart';

class JobsProvider extends ChangeNotifier {
  final GetJobsUseCase getJobsUseCase;
  final GetPotentialJobsUseCase getPotentialJobsUseCase;
  JobsProvider({required this.getJobsUseCase, required this.getPotentialJobsUseCase});

  List<Job>? _jobs;
  List<PotentialJob>? _potentialJobs;
  List<Course> _courses = [];
  List<Course> _allCourses = [];
  List<Course> get allCourses => _allCourses;
  String? _error;
  bool _isLoading = false;
  List<PotentialJob>? get potentialJobs => _potentialJobs;
  List<Job>? get jobs => _jobs;
  String? get error => _error;
  bool get isLoading => _isLoading;

  Future<void> loadJobs() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _jobs = await getJobsUseCase();
      _allCourses = _jobs?.expand((job) => job.recommendedCourses).toList() ?? [];
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  void setCourses(List<Course> newCourses) {
    _courses = newCourses;
    notifyListeners();
  }

  // Get course completion progress for a specific job
  double getProgressForJob(String jobId) {
    final job = jobs?.firstWhere(
      (j) => j.id == jobId,
      orElse: () => null as Job, // workaround to avoid compile-time error
    );

    if (job == null || job.recommendedCourses == null) return 0;
    final total = job.recommendedCourses!.length;
    final completed = job.recommendedCourses!.where((c) => c.completed).length;
    return total == 0 ? 0 : completed / total;
  }

// Toggle course completion for a specific job
  void toggleCompletion(String jobId, int courseIndex) {
    final job = jobs?.firstWhere(
      (j) => j.id == jobId,
      orElse: () => null as Job,
    );

    if (job == null || job.recommendedCourses == null) return;

    final course = job.recommendedCourses![courseIndex];
    course.completed = !course.completed;
    notifyListeners();
  }

  Future<void> loadPotentialJobs() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _potentialJobs = await getPotentialJobsUseCase();
    } catch (e) {
      _error = e.toString();
    }
  }

  Future<List<Course>> loadAllCourses() async {
    _isLoading = true;
    _error = null;
    notifyListeners();


    try {
      _jobs = await getJobsUseCase();
      _allCourses = _jobs?.expand((job) => job.recommendedCourses).toList() ?? [];
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }

    return allCourses;
  }
}
