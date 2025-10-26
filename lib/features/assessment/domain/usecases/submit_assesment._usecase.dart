import 'package:career_compass_flutter/features/assessment/domain/repositories/assesment_repository.dart';

import '../entity/question_answer.dart';

class SubmitAssessmentUseCase {
  final AssessmentRepository repository;

  SubmitAssessmentUseCase(this.repository);

  Future<void> execute({
    required String assessmentType,
    required List<QuestionAnswer> answers,
  }) {
    return repository.submitAssessment(
      type: assessmentType,
      answers: answers,
    );
  }
}