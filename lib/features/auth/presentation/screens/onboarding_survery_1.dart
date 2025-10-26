import 'package:career_compass_flutter/features/auth/presentation/providers/auth_provider.dart';
import 'package:career_compass_flutter/features/auth/presentation/providers/onboarding_provider.dart';
import 'package:career_compass_flutter/features/auth/presentation/widgets/country_dropdown.dart';
import 'package:career_compass_flutter/features/auth/presentation/widgets/numbered_progress_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart'; // <--- ADD THIS LINE if not already present

class OnboardingSurvey1 extends StatefulWidget {
  const OnboardingSurvey1({Key? key}) : super(key: key);

  @override
  State<OnboardingSurvey1> createState() => _OnboardingSurvey1State();
}

class _OnboardingSurvey1State extends State<OnboardingSurvey1> {
  final _formKey = GlobalKey<FormState>();
  String _selectedYear = 'Freshman';
  final TextEditingController _majorController = TextEditingController();
  final TextEditingController _gradYearController = TextEditingController();

  final List<String> _yearOptions = ['Freshman', 'Sophomore', 'Junior', 'Senior1(half studies finished)', 'Senior2(last year)'];

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _majorController.dispose();
    _gradYearController.dispose();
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
                          StepProgressLinearBar(context, currentStep: 1, totalSteps: 3),

                          // Icon and title
                          Center(
                            child: Column(
                              children: [
                                Icon(Icons.person_outline,
                                    size: 48, color: Theme.of(context).colorScheme.primary),
                                SizedBox(height: 16),
                                Text('Tell us about yourself',
                                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                SizedBox(height: 4),
                                Text('Help us understand your academic background',
                                    style: TextStyle(color: Colors.grey)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 32),

                          // Year of Study Dropdown
                          const Text('Year of Study'),
                          const SizedBox(height: 6),
                          DropdownButtonFormField<String>(
                            value: _selectedYear,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                            items: _yearOptions
                                .map((year) => DropdownMenuItem(
                                      value: year,
                                      child: Text(year),
                                    ))
                                .toList(),
                            onChanged: (value) {
                              setState(() {
                                _selectedYear = value!;
                              });
                            },
                          ),
                          const SizedBox(height: 16),

                          // Major Text Field
                          const Text('Major'),
                          const SizedBox(height: 6),
                          TextFormField(
                            controller: _majorController,
                            decoration: InputDecoration(
                              hintText: 'e.g. Computer Science, Business Administration',
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                            validator: (value) => value!.isEmpty ? 'Please enter your major' : null,
                          ),
                          const SizedBox(height: 16),

                          // Graduation Year
                          const Text('Expected Graduation Year'),
                          const SizedBox(height: 6),
                          TextFormField(
                            controller: _gradYearController,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(4),
                            ],
                            decoration: InputDecoration(
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              hintText: 'e.g. 2027',
                            ),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Enter graduation year';
                              }
                              final year = int.tryParse(value);
                              final currentYear = DateTime.now().year;

                              if (year == null || year > currentYear + 20) {
                                return 'Please enter a valid future year (e.g., between $currentYear and ${currentYear + 20})';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          //Country
                          const Text('Country'),
                          const SizedBox(height: 6),
                          CountryCodePickerFormField(
                              onChanged: (code) {
                                provider.countryController = code!;
                              },
                              initialCode: provider.countryController),
                          const SizedBox(height: 24),
                          // Buttons
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton.icon(
                                onPressed: () {
                                  context.go('/auth');
                                },
                                icon: const Icon(Icons.arrow_back),
                                label: const Text('Back'),
                              ),
                              ElevatedButton.icon(
                                onPressed: () {
                                  if (_formKey.currentState!.validate()) {
                                    provider.yearOfStudy = _selectedYear;
                                    provider.major = _majorController.text;
                                    provider.expectedGradYear = int.parse(_gradYearController.text);

                                    // Navigate to the next survey screen
                                    context.push('/onboarding/survey/2');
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
