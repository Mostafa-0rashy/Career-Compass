import 'package:career_compass_flutter/features/assessment/presentation/providers/assesment_provider.dart';
import 'package:career_compass_flutter/features/assessment/presentation/widgets/assessment_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class AssessmentScreen extends StatelessWidget {
  const AssessmentScreen({super.key});
  
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/dashboard'),
        ),
        title: const Text('Career Assessment'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                Icon(Icons.quiz, size: 64, color: Theme.of(context).primaryColor),
                const SizedBox(height: 16),
                const Text(
                  'Career Assessment Center',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Discover your strengths and interests',
                  style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                AssessmentCard(
                  title: 'Personality Test',
                  description: 'Understand your personality traits',
                  duration: '10 minutes',
                  icon: Icons.person_outline,
                  iconColor: Color(0xFF9C27B0),
                  path: '/assessment/personality',
                  assessmentType: 'personality',
                ),
                SizedBox(height: 16),
                AssessmentCard(
                  title: 'Skills Assessment',
                  description: 'Evaluate your skills and competencies',
                  duration: '15 minutes',
                  icon: Icons.build_outlined,
                  iconColor: Colors.green,
                  path: '/assessment/skills',
                  assessmentType: 'skills',
                ),
                SizedBox(height: 16),
                AssessmentCard(
                  title: 'Interest Assessment',
                  description: 'Explore what types of work and industries excite you most',
                  duration: '12 minutes',
                  icon: Icons.interests_outlined,
                  iconColor: Colors.orange,
                  path: '/assessment/interests',
                  assessmentType: 'interest',
                ),
                SizedBox(height: 16),
                AssessmentCard(
                  title: 'Values Assessment',
                  description: 'Identify what matters most to you in your career',
                  duration: '10 minutes',
                  icon: Icons.favorite_outline,
                  iconColor: Colors.red,
                  path: '/assessment/values',
                  assessmentType: 'values',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
