import 'package:career_compass_flutter/core/error/failures.dart';
import 'package:career_compass_flutter/features/auth/domain/entity/user.dart';
import 'package:career_compass_flutter/features/auth/domain/usecases/auth_usecase.dart';
import 'package:flutter/material.dart';
import 'package:dartz/dartz.dart';

class AuthProvider with ChangeNotifier {
  final AuthUsecase _authUsecase;

  AuthProvider(this._authUsecase);

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  String? _serverCode;
  String? verificationCode;
  String? email;
  String? password;
  String? errorMessage;
  User currentUser = User();
  String? major;
  String? yearOfStudy;
  String? collegeName;
  int? expectedGradYear;
  double? gpa;
  List<String> careerInterests = [];
  List<String> currentSkills = [];

  String countryController = 'US';

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<Either<Failure, String>> sendVerificationCode(String email, String password) async {
    _setLoading(true);
    this.email = email;
    this.password = password;
    final result = await _authUsecase.callSendVerificationCode(email);

    result.fold(
      (failure) => null,
      (code) => _serverCode = code,
    );
    if (result.isLeft()) {
      _setLoading(false);
      return Left(result.fold((l) => l, (r) => ServerFailure('Failed to send verification code')));
    }
    _setLoading(false);
    return result.map((code) {
      _serverCode = code;
      return code;
    });
  }

  Future<Either<Failure, bool>> validateCode(String inputCode) async {
    if (inputCode == _serverCode) {
      // Code is valid
      _serverCode = null;
      return Right(true); // Return true if the code is valid
    }
    // Code is invalid
    return Left(ServerFailure('Invalid verification code'));
  }

  Future<Either<Failure, void>> signIn(String email, String password) async {
    _setLoading(true);
    final result = await _authUsecase.callSignIn(email, password);
    currentUser = User(
      email: email,
      pass: password,
    );
    _setLoading(false);
    return result;
  }

  Future<Either<Failure, bool>> signUp() async {
    _setLoading(true);
    final result = await _authUsecase.callSignUp(email!, password!,
        major: major,
        yearOfStudy: yearOfStudy,
        collegeName: collegeName,
        expectedGradYear: expectedGradYear,
        gpa: gpa,
        careerInterests: careerInterests,
        currentSkills: currentSkills,
        countryCode: countryController);
    currentUser = User(
      email: email,
      pass: password,
    );
    _setLoading(false);

    return result.fold(
      (failure) {
        errorMessage = failure.message;
        return Left(failure);
      },
      (_) {
        _setLoading(false);
        return const Right(true);
      },
    );
  }

  Future <void> logout() async {
    _setLoading(true);
    await _authUsecase.callLogout();
    currentUser = User(); // Reset current user
    _setLoading(false);
  }
}
