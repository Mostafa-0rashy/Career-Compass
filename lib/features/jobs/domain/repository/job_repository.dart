import 'package:career_compass_flutter/features/jobs/data/job_datasource.dart';
import 'package:career_compass_flutter/features/jobs/domain/entity/job.dart';
import 'package:career_compass_flutter/features/jobs/domain/entity/potential_job.dart';

class JobRepository {
  final JobRemoteDataSource remoteDataSource;
  JobRepository({required this.remoteDataSource});
  Future<List<Job>> fetchJobs() async {
    final jobs = await remoteDataSource.fetchJobs();
    return jobs;
  }
  Future<List<PotentialJob>> fetchPotentialJob() async {
    final job = await remoteDataSource.fetchPotentialJob();
    return job;
  }
}