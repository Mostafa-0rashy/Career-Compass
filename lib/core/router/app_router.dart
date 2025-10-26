import 'package:career_compass_flutter/features/assessment/presentation/screens/interest_assessment_screen.dart';
import 'package:career_compass_flutter/features/assessment/presentation/screens/personality_assessment_screen.dart';
import 'package:career_compass_flutter/features/assessment/presentation/screens/skills_assessment_screen.dart';
import 'package:career_compass_flutter/features/assessment/presentation/screens/values_assessment_screen.dart';
import 'package:career_compass_flutter/features/auth/presentation/screens/onboarding_survery_1.dart';
import 'package:career_compass_flutter/features/auth/presentation/screens/onboarding_survey_2.dart';
import 'package:career_compass_flutter/features/auth/presentation/screens/onboarding_survey_3.dart';
import 'package:career_compass_flutter/features/jobs/presentation/screens/all_courses_screen.dart';
import 'package:career_compass_flutter/features/jobs/presentation/screens/courses_screen.dart';
import 'package:career_compass_flutter/features/jobs/presentation/screens/potential_job_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Import all screens
import '../../features/auth/presentation/screens/auth_screen.dart';
import '../../features/auth/presentation/screens/verify_email_screen.dart';
import '../../features/dashboard/screens/dashboard_screen.dart';
import '../../features/assessment/presentation/screens/assessment_screen.dart';
import '../../features/jobs/presentation/screens/jobs_screen.dart';
import '../../features/roadmap/screens/roadmap_screen.dart';
import '../../features/skills/screens/skills_screen.dart';
import '../../features/resources/screens/resources_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../shared/widgets/main_layout.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/auth',
  debugLogDiagnostics: true,
  routes: [
    GoRoute(
      path: '/auth',
      name: 'auth',
      builder: (context, state) => const AuthScreen(),
    ),
    GoRoute(
      path: '/verify-email',
      name: 'verify-email',
      builder: (context, state) => const VerifyEmailScreen(),
    ),
    GoRoute(
      path: '/onboarding/survey/1',
      name: 'onboarding_survey_1',
      builder: (context, state) => const OnboardingSurvey1(),
    ),
    GoRoute(
      path: '/onboarding/survey/2',
      name: 'onboarding_survey_2',
      builder: (context, state) => const OnboardingSurvey2(),
    ),
    GoRoute(
      path: '/onboarding/survey/3',
      name: 'onboarding_survey_3',
      builder: (context, state) => const OnboardingSurvey3(),
    ),
    GoRoute(
      path: '/assessment',
      name: 'assessment',
      builder: (context, state) => const AssessmentScreen(),
    ),
    GoRoute(
      path: '/assessment/personality',
      name: 'assessment_personality',
      builder: (context, state) => const PersonalityAssessmentScreen(),
    ),
    GoRoute(
      path: '/assessment/skills',
      name: 'assessment_skills',
      builder: (context, state) => const SkillsAssessmentScreen(),
    ),
    GoRoute(
      path: '/assessment/interests',
      name: 'assessment_interest',
      builder: (context, state) => const InterestAssessmentScreen(),
    ),
    GoRoute(
      path: '/assessment/values',
      name: 'assessment_values',
      builder: (context, state) => const ValuesAssessmentScreen(),
    ),
    ShellRoute(
      builder: (context, state, child) => MainLayout(child: child),
      routes: [
        GoRoute(
          path: '/dashboard',
          name: 'dashboard',
          builder: (context, state) => const DashboardScreen(),
        ),
        GoRoute(
          path: '/jobs',
          name: 'explorer',
          builder: (context, state) => const JobListScreen(),
        ),
        GoRoute(
          path: '/roadmap',
          name: 'roadmap',
          builder: (context, state) => const RoadmapScreen(),
        ),
        GoRoute(
          path: '/skills',
          name: 'skills',
          builder: (context, state) => const SkillsScreen(),
        ),
        GoRoute(
          path: '/resources',
          name: 'resources',
          builder: (context, state) => const ResourcesScreen(),
        ),
        GoRoute(
          path: '/profile',
          name: 'profile',
          builder: (context, state) => const ProfileScreen(),
        ),
        GoRoute(
          path: '/courses',
          builder: (context, state) {
            final jobId = state.extra as String;
            return CoursesScreen(jobId: jobId);
          },
        ),

        GoRoute(path: '/potential-jobs', name: 'potential_jobs', builder: (context, state) {
          return PotentialJobsScreen();
        }),
        GoRoute(
          path: '/all-courses',
          name: 'all_courses',
          builder: (context, state) {
            return AllCoursesScreen();
          },
        ),
      ],
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    appBar: AppBar(title: const Text('Page Not Found')),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: Theme.of(context).colorScheme.error),
          const SizedBox(height: 16),
          Text('Page not found', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text(state.error.toString(), textAlign: TextAlign.center),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => context.go('/dashboard'),
            child: const Text('Go to Dashboard'),
          ),
        ],
      ),
    ),
  ),
);
