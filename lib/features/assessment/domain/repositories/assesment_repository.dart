import 'package:career_compass_flutter/core/error/failures.dart';
import 'package:career_compass_flutter/features/assessment/data/datasource/assesment_data_source.dart';
import 'package:career_compass_flutter/features/assessment/domain/entity/question_answer.dart';

class AssessmentRepository {
  final AssessmentRemoteDataSource remoteDataSource;
  AssessmentRepository({required this.remoteDataSource});
  Future<void> submitAssessment({
    required String type,
    required List<QuestionAnswer> answers,
  }) {
    return remoteDataSource.submitAssessment(
      type,
      answers,
    );
  }
  Future<bool> checkDoneAssessment({
    required String type,
  }) async {
    try {
      return await remoteDataSource.checkDoneAssessment(type);
    } on AuthFailure catch (e) {
      throw e; 
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }
  Future<bool> checkAllAssessment() async {
    try {
      return await remoteDataSource.checkAllAssessment();
    } on AuthFailure catch (e) {
      rethrow; 
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }
}
