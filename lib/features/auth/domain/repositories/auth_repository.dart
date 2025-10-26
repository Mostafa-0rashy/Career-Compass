import 'package:career_compass_flutter/core/error/failures.dart';
import 'package:career_compass_flutter/features/auth/data/datasource/auth_remote_data_source.dart';
import 'package:career_compass_flutter/features/auth/domain/entity/user.dart';
import 'package:flutter/material.dart';
import 'package:dartz/dartz.dart';

class AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepository({required this.remoteDataSource});

  Future<Either<Failure, void>> signIn(String email, String password) async {
    try {
      await remoteDataSource.signIn(email, password);
      return const Right(null);
    } on AuthFailure catch (e) {
      debugPrint('AuthRepository signIn error: ${e.message}');
      return Left(e);
    } catch (e) {
      debugPrint('AuthRepository signIn unexpected error: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  Future<Either<Failure, bool>> signUp(String email, String password,
      {String? major,
      String? yearOfStudy,
      String? collegeName,
      int? expectedGradYear,
      double? gpa,
      List<String>? careerInterests,
      List<String>? currentSkills,
      String? countryCode}) async {
    try {
      await remoteDataSource.signUp(email, password,
          major: major,
          yearOfStudy: yearOfStudy,
          collegeName: collegeName,
          expectedGradYear: expectedGradYear,
          gpa: gpa,
          careerInterests: careerInterests,
          currentSkills: currentSkills,
          countryCode: countryCode);
      return const Right(true);
    } on AuthFailure catch (e) {
      debugPrint('AuthRepository signUp error: ${e.message}');
      return Left(e);
    } catch (e) {
      debugPrint('AuthRepository signUp unexpected error: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<String?> getAuthToken() async {
    try {
      return await remoteDataSource.getAuthToken();
    } catch (e) {
      debugPrint('AuthRepositoryImpl getAuthToken error: $e');
      return null; // Or throw a specific failure if needed
    }
  }

  @override
  Future<void> deleteAuthToken() async {
    try {
      await remoteDataSource.deleteAuthToken();
    } catch (e) {
      debugPrint('AuthRepository deleteAuthToken error: $e');
      // Handle error, perhaps log it
    }
  }



  Future<Either<Failure, String>> sendVerificationCode(String email) async {
    try {
      final code = await remoteDataSource.sendVerificationCode(email);
      return Right(code);
    } catch (e) {
      debugPrint('AuthRepository sendVerificationCode error: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  Future<Either<Failure, void>> logout() async {
    try {
      await remoteDataSource.logout();
      return const Right(null);
    } on AuthFailure catch (e) {
      debugPrint('AuthRepository logout error: ${e.message}');
      return Left(e);
    } catch (e) {
      debugPrint('AuthRepository logout unexpected error: $e');
      return Left(ServerFailure(e.toString()));
    }
  }
}
