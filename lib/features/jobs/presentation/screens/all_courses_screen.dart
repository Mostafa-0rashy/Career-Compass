import 'package:career_compass_flutter/features/jobs/presentation/providers/jobs_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class AllCoursesScreen extends StatefulWidget {
  const AllCoursesScreen({super.key});

  @override
  State<AllCoursesScreen> createState() => _AllCoursesScreenState();
}

class _AllCoursesScreenState extends State<AllCoursesScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<JobsProvider>(context, listen: false).loadAllCourses();
    });
  }

  @override
  Widget build(BuildContext context) {
    final jobsProvider = Provider.of<JobsProvider>(context);
    final allCourses = jobsProvider.allCourses;

    return Scaffold(
      appBar: AppBar(title: const Text('Recommended Courses')),
      body: jobsProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : jobsProvider.error != null
              ? Center(child: Text('Error: ${jobsProvider.error}'))
              : allCourses.isEmpty
                  ? const Center(child: Text('No courses available.'))
                  : ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: allCourses.length,
                      itemBuilder: (context, index) {
                        final course = allCourses[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(16),
                            title: Text(
                              course.title,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(course.provider),
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.launch, color: Colors.blueAccent),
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
    );
  }
}
