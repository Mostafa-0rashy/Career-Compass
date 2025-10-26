import 'package:flutter/material.dart';

class AssessmentQuestionsCard extends StatelessWidget {
  final String question;
  final List<String> options;
  final int? selectedIndex;
  final Function(int)? onOptionSelected;

  const AssessmentQuestionsCard({
    super.key,
    required this.question,
    required this.options,
    this.selectedIndex,
    this.onOptionSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              question,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            ...List.generate(options.length, (index) {
              return ListTile(
                title: Text(options[index]),
                leading: Radio<int>(
                  value: index,
                  groupValue: selectedIndex,
                  onChanged: (value) {
                    if (onOptionSelected != null && value != null) {
                      onOptionSelected!(value);
                    }
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
