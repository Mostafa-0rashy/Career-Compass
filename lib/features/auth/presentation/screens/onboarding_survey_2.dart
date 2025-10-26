import 'package:career_compass_flutter/features/auth/presentation/providers/auth_provider.dart';
import 'package:career_compass_flutter/features/auth/presentation/providers/onboarding_provider.dart';
import 'package:career_compass_flutter/features/auth/presentation/widgets/numbered_progress_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class OnboardingSurvey2 extends StatefulWidget {
  const OnboardingSurvey2({Key? key}) : super(key: key);

  @override
  State<OnboardingSurvey2> createState() => _OnboardingSurvey2State();
}

class _OnboardingSurvey2State extends State<OnboardingSurvey2> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _collegeNameController = TextEditingController();
  final TextEditingController _gpaController = TextEditingController();
  final TextEditingController _currentSkills = TextEditingController();

  List<String> _selectedSkills = [];

  final List<String> _allSkillsOptions = [
    'Programming',
    'Data Analysis',
    'Communication',
    'Leadership',
    'Project Management',
    'Problem Solving',
    'Research',
    'Writing',
    'Public Speaking',
    'Teamwork',
    'Critical Thinking',
    'Time Management',
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _collegeNameController.dispose();
    _gpaController.dispose();
    _currentSkills.dispose();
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
                          StepProgressLinearBar(context, currentStep: 2, totalSteps: 3),

                          // Icon and title
                          Center(
                            child: Column(
                              children: [
                                Icon(Icons.school_outlined,
                                    size: 48, color: Theme.of(context).colorScheme.primary),
                                const SizedBox(height: 16),
                                const Text('Academic Details',
                                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                const SizedBox(height: 4),
                                const Text('Additional Information about your studies',
                                    style: TextStyle(color: Colors.grey)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 32),
                          // College Text Field
                          const Text('College/University'),
                          const SizedBox(height: 6),
                          TextFormField(
                            controller: _collegeNameController,
                            decoration: InputDecoration(
                              hintText: 'e.g. Harvard University',
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                            validator: (value) =>
                                value!.isEmpty ? 'Please enter your college/university' : null,
                          ),
                          const SizedBox(height: 16),

                          // GPA
                          const Text('GPA (optional)'),
                          const SizedBox(height: 6),
                          TextFormField(
                            controller: _gpaController,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(4),
                            ],
                            decoration: InputDecoration(
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              hintText: 'e.g. 3.5',
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return null; // Allow empty GPA
                              }
                              final gpa = double.tryParse(value);
                              if (gpa == null || gpa < 0 || gpa > 4) {
                                return 'Please enter a valid GPA\n(e.g., between 0 and 4)';
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 32),
                          // Current Skills Section
                          const Text('Current Skills'),
                          const SizedBox(height: 6),
                          Text(
                            'Select skills you already have',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall!
                                .copyWith(color: Colors.grey[600]),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 5.0, // horizontal spacing between chips
                            runSpacing: 5.0, // vertical spacing between lines of chips
                            children: _allSkillsOptions.map((skill) {
                              final isSelected = _selectedSkills.contains(skill);
                              return FilterChip(
                                label: Text(skill),
                                selected: isSelected,
                                onSelected: (selected) {
                                  setState(() {
                                    if (selected) {
                                      _selectedSkills.add(skill);
                                    } else {
                                      _selectedSkills.remove(skill);
                                    }
                                  });
                                },
                                selectedColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                                checkmarkColor: Theme.of(context).colorScheme.primary,
                                labelStyle: TextStyle(
                                  color: isSelected
                                      ? Theme.of(context).colorScheme.primary
                                      : Colors.black87,
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                ),
                                showCheckmark: true, // Show checkmark for selected chips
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
                                onPressed: () {
                                  if (_formKey.currentState!.validate()) {
                                    provider.collegeName = _collegeNameController.text;
                                    provider.gpa = _gpaController.text.isNotEmpty
                                        ? double.parse(_gpaController.text)
                                        : null;
                                    provider.currentSkills = _selectedSkills;

                                    // Navigate to the next survey screen
                                    context.push('/onboarding/survey/3');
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
