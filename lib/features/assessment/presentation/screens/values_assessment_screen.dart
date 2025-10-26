import 'package:career_compass_flutter/features/assessment/domain/entity/question_answer.dart';
import 'package:career_compass_flutter/features/assessment/presentation/providers/assesment_provider.dart';
import 'package:career_compass_flutter/features/assessment/presentation/widgets/assesment_questions_card_wdiget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class ValuesAssessmentScreen extends StatefulWidget {
  const ValuesAssessmentScreen({super.key});

  @override
  State<ValuesAssessmentScreen> createState() => _ValuesAssessmentScreenState();
}

class _ValuesAssessmentScreenState extends State<ValuesAssessmentScreen> {
  int currentQuestionIndex = 0;
  List<int?> selectedOptions = [];
  List<QuestionAnswer> questionAnswers = [];
  final List<Map<String, dynamic>> questions = [
    {
      'question': 'Most important career factor:',
      'options': [
        'Job security',
        'Growth opportunities',
        'Work-life balance',
        'High salary',
      ],
    },
    {
      'question': 'Preferred company culture:',
      'options': [
        'Innovative and fast-paced',
        'Stable and traditional',
        'Collaborative and supportive',
        'Competitive and results-driven',
      ],
    },
    {
      'question': 'Work impact preference:',
      'options': [
        'Global influence',
        'Local community',
        'Individual clients',
        'Team success',
      ],
    },
    {
      'question': 'Career advancement style:',
      'options': [
        'Steady progression',
        'Rapid advancement',
        'Lateral movement',
        'Specialization',
      ],
    },
    {
      'question': 'Work schedule importance:',
      'options': [
        'Very flexible',
        'Somewhat flexible',
        'Standard hours',
        'Extended hours acceptable',
      ],
    },
    // Add more questions as needed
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
          assessmentType: 'values',
          answers: questionAnswers,
        );

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Assessment submitted successfully!')),
        );
        assessmentProvider.checkDoneAssessment(assessmentType: 'values');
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
        title: const Text('Values Assessment'),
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
