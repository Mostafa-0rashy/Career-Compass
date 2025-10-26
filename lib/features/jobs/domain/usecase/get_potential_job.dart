
import 'package:career_compass_flutter/features/jobs/domain/entity/job.dart';
import 'package:career_compass_flutter/features/jobs/domain/entity/potential_job.dart';
import 'package:career_compass_flutter/features/jobs/domain/repository/job_repository.dart';

class GetPotentialJobsUseCase {
  final JobRepository repository;

  GetPotentialJobsUseCase(this.repository);

  Future<List<PotentialJob>> call() async {
    return await repository.fetchPotentialJob();
  }
}
