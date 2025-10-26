
import 'package:career_compass_flutter/features/jobs/domain/entity/job.dart';
import 'package:career_compass_flutter/features/jobs/domain/repository/job_repository.dart';

class GetJobsUseCase {
  final JobRepository repository;

  GetJobsUseCase(this.repository);

  Future<List<Job>> call() async {
    return await repository.fetchJobs();
  }
}