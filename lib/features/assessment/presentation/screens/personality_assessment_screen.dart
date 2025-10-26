import 'package:career_compass_flutter/features/assessment/domain/entity/question_answer.dart';
import 'package:career_compass_flutter/features/assessment/presentation/providers/assesment_provider.dart';
import 'package:career_compass_flutter/features/assessment/presentation/widgets/assesment_questions_card_wdiget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class PersonalityAssessmentScreen extends StatefulWidget {
  const PersonalityAssessmentScreen({super.key});

  @override
  State<PersonalityAssessmentScreen> createState() => _PersonalityAssessmentScreenState();
}

class _PersonalityAssessmentScreenState extends State<PersonalityAssessmentScreen> {
  int currentQuestionIndex = 0;
  List<int?> selectedOptions = [];
  List<QuestionAnswer> questionAnswers = [];

  final List<Map<String, dynamic>> questions = [
    {
      'question': 'In group projects, I prefer to:',
      'options': [
        'Lead the team',
        'Contribute ideas',
        'Focus on execution',
        'Support others',
      ],
    },
    {
      'question': 'When facing a challenge, I usually:',
      'options': [
        'Analyze the situation',
        'Trust my instincts',
        'Consult with others',
        'Take immediate action',
      ],
    },
    {
      'question': 'My ideal work environment is:',
      'options': [
        'Lead the team',
        'Contirbute ideas',
        'Focus on execution',
        'Support others',
      ],
    },
    {
      'question': 'In stressful situations, I tend to:',
      'options': [
        'Stay calm and collected',
        'Seek support from others',
        'Take charge and solve the problem',
        'Reflect and analyze the situation',
      ],
    },
    {
      'question': 'I am most motivated by:',
      'options': [
        'Achievement and recognition',
        'Learning and growth',
        'Helping others',
        'Financial success',
      ],
    },
    {
      'question': 'When making decisions, I:',
      'options': [
        'Consider all options carefully',
        'Go with my gut feeling',
        'Seek input from others',
        'Follow proven methods',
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
          assessmentType: 'personality',
          answers: questionAnswers,
        );

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Assessment submitted successfully!')),
        );
        assessmentProvider.checkDoneAssessment(assessmentType: 'personality');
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
        title: const Text('Personality Assessment'),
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
