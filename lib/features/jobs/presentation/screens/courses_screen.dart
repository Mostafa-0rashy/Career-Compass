import 'package:career_compass_flutter/features/jobs/domain/entity/job.dart';
import 'package:career_compass_flutter/features/jobs/presentation/providers/jobs_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class CoursesScreen extends StatelessWidget {
  final String jobId;

  const CoursesScreen({super.key, required this.jobId});

  @override
  Widget build(BuildContext context) {
    final jobsProvider = Provider.of<JobsProvider>(context);
    final Job? job = jobsProvider.jobs?.firstWhere(
      (job) => job.id == jobId,
      orElse: () => null as Job, 
    );

    if (job == null) {
      return const Scaffold(
        body: Center(child: Text('Job not found')),
      );
    }

    final courses = job.recommendedCourses ?? [];

    return Scaffold(
      appBar: AppBar(title: const Text('Recommended Courses')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: LinearProgressIndicator(
              value: jobsProvider.getProgressForJob(jobId),
              minHeight: 10,
              backgroundColor: Colors.grey[300],
              color: Colors.green,
            ),
          ),
          Text(
            '${(jobsProvider.getProgressForJob(jobId) * 100).toStringAsFixed(0)}% Completed',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: courses.length,
              itemBuilder: (context, index) {
                final course = courses[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: Checkbox(
                      value: course.completed,
                      onChanged: (_) => jobsProvider.toggleCompletion(jobId, index),
                    ),
                    title: Text(course.title),
                    subtitle: Text(course.provider),
                    trailing: IconButton(
                      icon: const Icon(Icons.launch),
                      onPressed: () async {
                        final uri = Uri.parse(course.url);
                        if (await canLaunchUrl(uri)) {
                          await launchUrl(uri, mode: LaunchMode.externalApplication);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Could not open the link')),
                          );
                        }
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
