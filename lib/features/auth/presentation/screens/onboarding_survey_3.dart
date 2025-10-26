import 'package:career_compass_flutter/features/auth/presentation/providers/auth_provider.dart';
import 'package:career_compass_flutter/features/auth/presentation/providers/onboarding_provider.dart';
import 'package:career_compass_flutter/features/auth/presentation/widgets/numbered_progress_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class OnboardingSurvey3 extends StatefulWidget {
  const OnboardingSurvey3({Key? key}) : super(key: key);

  @override
  State<OnboardingSurvey3> createState() => _OnboardingSurvey3State();
}

class _OnboardingSurvey3State extends State<OnboardingSurvey3> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _currentCareerInterests = TextEditingController();

  List<String> _selectedCareerInterests = [];

  final List<String> _allCareerInterestsOptions = [
    'Software Development',
    'Data Science',
    'Product Management',
    'Design',
    'Marketing',
    'Sales',
    'Finance',
    'Human Resources',
    'Operations',
    'Entrepreneurship',
    'Consulting',
    'Healthcare',
    'Education',
    'Non-Profit',
    'Government',
    'Entertainment & Media',
    'Engineering',
    'Research & Development',
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _currentCareerInterests.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AuthProvider>();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.black,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: const Color(0xFFF8FAFC),
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  const Text(
                    'Welcome to CareerCompass!',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Let\'s set up your profile to get personalized career guidance',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 32),

                  // Card
                  Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Progress bar
                          StepProgressLinearBar(context, currentStep: 3, totalSteps: 3),

                          // Icon and title
                          Center(
                            child: Column(
                              children: [
                                Icon(Icons.track_changes,
                                    size: 48, color: Theme.of(context).colorScheme.primary),
                                const SizedBox(height: 16),
                                const Text('Career Interests',
                                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                const SizedBox(height: 4),
                                const Text('What areas of work interest you?',
                                    style: TextStyle(color: Colors.grey)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 32),
                          // Career Interests  Section
                          const Text('Career Intrests'),
                          const SizedBox(height: 6),
                          Text(
                            'Select your areas of interest',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall!
                                .copyWith(color: Colors.grey[600]),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 5.0,
                            runSpacing: 5.0,
                            children: _allCareerInterestsOptions.map((interest) {
                              final isSelected = _selectedCareerInterests.contains(interest);
                              return FilterChip(
                                label: Text(interest),
                                selected: isSelected,
                                onSelected: (selected) {
                                  setState(() {
                                    if (selected) {
                                      _selectedCareerInterests.add(interest);
                                    } else {
                                      _selectedCareerInterests.remove(interest);
                                    }
                                  });
                                },
                                selectedColor:
                                    Theme.of(context).colorScheme.primary.withOpacity(0.1),
                                checkmarkColor: Theme.of(context).colorScheme.primary,
                                labelStyle: TextStyle(
                                  color: isSelected
                                      ? Theme.of(context).colorScheme.primary
                                      : Colors.black87,
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                ),
                                showCheckmark: true,
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 32),
                          // Buttons
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton.icon(
                                onPressed: () {
                                  context.pop();
                                },
                                icon: const Icon(Icons.arrow_back),
                                label: const Text('Back'),
                              ),
                              ElevatedButton.icon(
                                onPressed: () async {
                                  if (_formKey.currentState!.validate()) {
                                    provider.careerInterests = _selectedCareerInterests;

                                    final signUpResult = await provider.signUp();
                                    signUpResult.fold(
                                      (failure) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                              content:
                                                  Text('Failed to save data. Please try again.')),
                                        );
                                      },
                                      (result) {
                                        if (result == true) {
                                          context.go('/dashboard');
                                        } else {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            const SnackBar(
                                                content:
                                                    Text('Failed to save data. Please try again.')),
                                          );
                                        }
                                      },
                                    );
                                  }
                                },
                                icon: const Icon(Icons.arrow_forward),
                                label: const Text('Next'),
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
