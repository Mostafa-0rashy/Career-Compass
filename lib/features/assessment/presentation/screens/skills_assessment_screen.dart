import 'package:career_compass_flutter/features/assessment/domain/entity/question_answer.dart';
import 'package:career_compass_flutter/features/assessment/presentation/providers/assesment_provider.dart';
import 'package:career_compass_flutter/features/assessment/presentation/widgets/assesment_questions_card_wdiget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SkillsAssessmentScreen extends StatefulWidget {
  const SkillsAssessmentScreen({super.key});

  @override
  State<SkillsAssessmentScreen> createState() => _SkillsAssessmentScreenState();
}

class _SkillsAssessmentScreenState extends State<SkillsAssessmentScreen> {
  int currentQuestionIndex = 0;
  List<int?> selectedOptions = [];
  List<QuestionAnswer> questionAnswers = [];

  final List<Map<String, dynamic>> questions = [
    {
      'question': 'Rate your communication skills:',
      'options': [
        'Excellent',
        'Good',
        'Average',
        'Needs Improvement',
      ],
    },
    {
      'question': 'How comfortable are you with technology?',
      'options': [
        'Very Comfortable',
        'Comfortable',
        'Somewhat Comfortable',
        'Not Comfortable',
      ],
    },
    {
      'question': 'Your analytical thinking ability:',
      'options': [
        'Very Strong',
        'Strong',
        'Moderate',
        'Devolping',
      ],
    },
    {
      'question': 'Leadership Experience',
      'options': [
        'Extensive',
        'Some experience',
        'Limted',
        'None',
      ],
    },
    {
      'question': 'Project Management Skills',
      'options': [
        'Expert Level',
        'Proficient',
        'Basic',
        'Beginner',
      ],
    }
  ];

  @override
  void initState() {
    super.initState();
    selectedOptions = List.filled(questions.length, null);
  }

  void nextQuestion() async {
    final assessmentProvider = Provider.of<AssessmentProvider>(context, listen: false);

    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
      });
    } else {
      try {
        await assessmentProvider.submitAssessment(
          assessmentType: 'skills',
          answers: questionAnswers,
        );

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Assessment submitted successfully!')),
        );
        assessmentProvider.checkDoneAssessment(assessmentType: 'skills');
        context.go('/assessment');
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Error: ${assessmentProvider.errorMessage ?? 'Something went wrong'}')),
        );
      }
    }
  }

  void previousQuestion() {
    if (currentQuestionIndex > 0) {
      setState(() {
        currentQuestionIndex--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final current = questions[currentQuestionIndex];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Skills Assessment'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            LinearProgressIndicator(
              value: (currentQuestionIndex + 1) / questions.length,
              backgroundColor: Colors.grey[300],
              minHeight: 6,
            ),
            const SizedBox(height: 24),
            AssessmentQuestionsCard(
              question: current['question'],
              options: List<String>.from(current['options']),
              selectedIndex: selectedOptions[currentQuestionIndex],
              onOptionSelected: (int selected) {
                setState(() {
                  selectedOptions[currentQuestionIndex] = selected;
                  final questionText = current['question'];
                  final answerText = current['options'][selected];

                  final existingIndex =
                      questionAnswers.indexWhere((qa) => qa.question == questionText);
                  if (existingIndex != -1) {
                    questionAnswers[existingIndex] =
                        QuestionAnswer(question: questionText, answer: answerText);
                  } else {
                    questionAnswers.add(QuestionAnswer(question: questionText, answer: answerText));
                  }
                });
              },
            ),
            const Spacer(),
            Consumer<AssessmentProvider>(
              builder: (context, assessmentProvider, child) {
                if (assessmentProvider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                return Row(
                  children: [
                    if (currentQuestionIndex > 0)
                      TextButton(
                        onPressed: previousQuestion,
                        child: const Text('Previous'),
                      ),
                    const Spacer(),
                    ElevatedButton(
                      onPressed:
                          selectedOptions[currentQuestionIndex] != null ? nextQuestion : null,
                      child: Text(currentQuestionIndex == questions.length - 1 ? 'Finish' : 'Next'),
                    ),
                  ],
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
