import 'package:career_compass_flutter/features/assessment/domain/repositories/assesment_repository.dart';


class CheckAllAssessmentUseCase {
  final AssessmentRepository repository;

  CheckAllAssessmentUseCase(this.repository);

  Future<bool> execute() {
    return repository.checkAllAssessment();
  }
}