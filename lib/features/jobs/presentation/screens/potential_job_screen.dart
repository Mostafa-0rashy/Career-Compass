import 'package:career_compass_flutter/features/jobs/domain/entity/potential_job.dart';
import 'package:career_compass_flutter/features/jobs/presentation/providers/jobs_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PotentialJobsScreen extends StatefulWidget {
  const PotentialJobsScreen({Key? key}) : super(key: key);

  @override
  State<PotentialJobsScreen> createState() => _PotentialJobsScreenState();
}

class _PotentialJobsScreenState extends State<PotentialJobsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final jobsProvider = Provider.of<JobsProvider>(context, listen: false);
      jobsProvider.loadPotentialJobs();
    });
  }

  @override
  Widget build(BuildContext context) {
    final jobsProvider = Provider.of<JobsProvider>(context);
    final jobs = jobsProvider.potentialJobs;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Potential Job Opportunities'),
        centerTitle: true,
        backgroundColor: Colors.grey[300],
      ),
      body: jobs?.isEmpty ?? true
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: jobs?.length ?? 0,
              itemBuilder: (context, index) {
                final job = jobs![index];
                return Card(
                  elevation: 5,
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title with Icon
                        Row(
                          children: [
                            const Icon(Icons.work_outline, size: 24, color: Colors.black87),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                job.title,
                                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),

                        // Salary Row
                        Row(
                          children: [
                            const Icon(Icons.monetization_on, color: Colors.green),
                            const SizedBox(width: 6),
                            Text(
                              job.expectedSalary,
                              style: const TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),

                        // Summary
                        const Text(
                          "Summary:",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          job.summary,
                          style: const TextStyle(fontSize: 14, color: Colors.black87),
                        ),

                        const SizedBox(height: 12),

                        // Location Type Chips
                        Wrap(
                          spacing: 8,
                          children: job.locationType.map((type) {
                            return Chip(
                              label: Text(type),
                              backgroundColor: Colors.blue.shade50,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              labelStyle: const TextStyle(color: Colors.blueAccent),
                              avatar:
                                  const Icon(Icons.location_on, size: 16, color: Colors.blueAccent),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
