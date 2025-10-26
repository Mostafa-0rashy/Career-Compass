import 'package:career_compass_flutter/core/theme/app_theme.dart';
import 'package:career_compass_flutter/features/assessment/data/datasource/assesment_data_source.dart';
import 'package:career_compass_flutter/features/assessment/domain/repositories/assesment_repository.dart';
import 'package:career_compass_flutter/features/assessment/domain/usecases/check_all_assesments_usecase.dart';
import 'package:career_compass_flutter/features/assessment/domain/usecases/check_done_assesment_usecase.dart';
import 'package:career_compass_flutter/features/assessment/domain/usecases/submit_assesment._usecase.dart';
import 'package:career_compass_flutter/features/assessment/presentation/providers/assesment_provider.dart';
import 'package:career_compass_flutter/features/auth/data/datasource/secure_token_storage.dart';
import 'package:career_compass_flutter/features/auth/domain/repositories/auth_repository.dart';
import 'package:career_compass_flutter/features/auth/domain/repositories/onboarding_survey_repository.dart';
import 'package:career_compass_flutter/features/auth/domain/usecases/onboarding_survey_usecase.dart';
import 'package:career_compass_flutter/features/auth/presentation/providers/auth_provider.dart';
import 'package:career_compass_flutter/features/auth/presentation/providers/onboarding_provider.dart';
import 'package:career_compass_flutter/features/jobs/data/job_datasource.dart';
import 'package:career_compass_flutter/features/jobs/domain/repository/job_repository.dart';
import 'package:career_compass_flutter/features/jobs/domain/usecase/get_jobs.dart';
import 'package:career_compass_flutter/features/jobs/domain/usecase/get_potential_job.dart';
import 'package:career_compass_flutter/features/jobs/presentation/providers/jobs_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/auth/data/datasource/auth_remote_data_source.dart';
import 'features/auth/domain/usecases/auth_usecase.dart';
import 'core/router/app_router.dart';
void main() {
  // Create the real data source and repository
  final secureTokenStorage = SecureTokenStorage();

  final authRemoteDataSource = AuthRemoteDataSource(tokenStorage: secureTokenStorage);
  final authRepository = AuthRepository(remoteDataSource: authRemoteDataSource);
  final authUsecase = AuthUsecase(authRepository);
  final onboardingSurveyRepository = OnboardingSurveyRepository(remoteDataSource: authRemoteDataSource);
  final assessmentDataSource = AssessmentRemoteDataSource(tokenStorage: secureTokenStorage);
  final assessmentRepository = AssessmentRepository(remoteDataSource: assessmentDataSource);
  final submitAssessmentUseCase = SubmitAssessmentUseCase(assessmentRepository);
  final checkDoneAssessmentUseCase=CheckDoneAssessmentUseCase(assessmentRepository);
  final checkAllAssessmentsUseCase = CheckAllAssessmentUseCase(assessmentRepository);
  final jobDataSource=JobRemoteDataSource(tokenStorage: secureTokenStorage);
  final jobRepository=JobRepository(remoteDataSource: jobDataSource);
  final getJobsUseCase = GetJobsUseCase( jobRepository);
  final getPotentialJobsUseCase = GetPotentialJobsUseCase(jobRepository);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(authUsecase),
        ),
        ChangeNotifierProvider(
          create: (_) => AssessmentProvider(submitAssessmentUseCase,checkDoneAssessmentUseCase, checkAllAssessmentsUseCase),
        ),
        ChangeNotifierProvider(create: (_) => JobsProvider(getJobsUseCase: getJobsUseCase, getPotentialJobsUseCase: getPotentialJobsUseCase)),
      ],
      child: const CareerCompassApp(),
    ),
  );
}

class CareerCompassApp extends StatelessWidget {
  const CareerCompassApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Career Compass',
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
            theme: ThemeData(
        colorScheme: AppTheme.lightColorScheme,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: AppTheme.darkColorScheme,
        useMaterial3: true,
      ),
      themeMode: ThemeMode.system, // or ThemeMode.light/dark
    );
  }
}
