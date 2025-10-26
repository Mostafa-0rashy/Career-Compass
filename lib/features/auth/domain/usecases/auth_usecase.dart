import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/auth_repository.dart';

class AuthUsecase {
  final AuthRepository repository;

  AuthUsecase(this.repository);

  /// Executes the sign-in operation.
  Future<Either<Failure, void>> callSignIn(String email, String password) async {
    return await repository.signIn(email, password);
  }

  /// Executes the sign-up operation.
  Future<Either<Failure, bool>> callSignUp(String email, String password,
      {String? major,
      String? yearOfStudy,
      String? collegeName,
      int? expectedGradYear,
      double? gpa,
      List<String>? careerInterests,
      List<String>? currentSkills,
      String? countryCode}) async {
    return await repository.signUp(email, password,
        major: major,
        yearOfStudy: yearOfStudy,
        collegeName: collegeName,
        expectedGradYear: expectedGradYear,
        gpa: gpa,
        careerInterests: careerInterests,
        currentSkills: currentSkills,
        countryCode: countryCode);
  }

  Future<Either<Failure, String>> callSendVerificationCode(String email) {
    return repository.sendVerificationCode(email);
  }

  Future<Either<Failure, void>> callLogout() async {
    return await repository.logout();
  }
}
