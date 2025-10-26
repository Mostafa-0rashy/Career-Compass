import 'package:career_compass_flutter/features/assessment/domain/repositories/assesment_repository.dart';


class CheckDoneAssessmentUseCase {
  final AssessmentRepository repository;

  CheckDoneAssessmentUseCase(this.repository);

  Future<bool> execute({
    required String assessmentType,
  }) {
    return repository.checkDoneAssessment(
      type: assessmentType,
    );
  }
}