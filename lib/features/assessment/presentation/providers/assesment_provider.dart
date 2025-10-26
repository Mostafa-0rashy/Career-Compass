import 'package:career_compass_flutter/features/assessment/domain/usecases/check_all_assesments_usecase.dart';
import 'package:career_compass_flutter/features/assessment/domain/usecases/check_done_assesment_usecase.dart';
import 'package:career_compass_flutter/features/assessment/domain/usecases/submit_assesment._usecase.dart';
import 'package:flutter/material.dart';
import 'package:career_compass_flutter/features/assessment/domain/entity/question_answer.dart';

class AssessmentProvider with ChangeNotifier {
  final List<QuestionAnswer> _answers = [];
  bool _isLoading = false;
  String? _errorMessage;
  final SubmitAssessmentUseCase submitAssessmentUseCase;
  final CheckDoneAssessmentUseCase checkDoneAssessmentUseCase;
  final CheckAllAssessmentUseCase checkAllAssessmentsUseCase;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  AssessmentProvider(this.submitAssessmentUseCase, this.checkDoneAssessmentUseCase, this.checkAllAssessmentsUseCase);

  Future<void> submitAssessment({
    required String assessmentType,
    required List<QuestionAnswer> answers,
  }) async {
    _setLoading(true);

    try {
      await submitAssessmentUseCase.execute(
        assessmentType: assessmentType,
        answers: answers,
      );
      _errorMessage = null; // Clear any previous errors
    } catch (e) {
      _errorMessage = e.toString();
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

Future<bool> checkDoneAssessment({
    required String assessmentType,
  }) async {
    _setLoading(true);
    try {
      return await checkDoneAssessmentUseCase.execute(
        assessmentType: assessmentType,
      );
    } catch (e) {
      _errorMessage = e.toString();
      rethrow;
    } finally {
      _setLoading(false);
    }
  }
  void clearAnswers() {
    _answers.clear();
    notifyListeners();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  Future<bool> checkAllAssessments() async {
    _setLoading(true);
    try {
      return await checkAllAssessmentsUseCase.execute(
      );
    } catch (e) {
      _errorMessage = e.toString();
      rethrow;
    } finally {
      _setLoading(false);
    }
  }
}
