import 'package:career_compass_flutter/features/jobs/data/job_datasource.dart';
import 'package:career_compass_flutter/features/jobs/presentation/screens/courses_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:career_compass_flutter/features/jobs/domain/entity/job.dart';
import 'package:career_compass_flutter/features/auth/domain/repositories/token_storage.dart';

import 'package:career_compass_flutter/features/jobs/presentation/providers/jobs_provider.dart';
import 'package:url_launcher/url_launcher.dart';

class JobListScreen extends StatefulWidget {
  const JobListScreen({super.key});

  @override
  State<JobListScreen> createState() => _JobListScreenState();
}

class _JobListScreenState extends State<JobListScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => Provider.of<JobsProvider>(context, listen: false).loadJobs());
  }

  @override
  Widget build(BuildContext context) {
    final jobsProvider = Provider.of<JobsProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Job Recommendations')),
      body: jobsProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : jobsProvider.error != null
              ? Center(child: Text('Error: ${jobsProvider.error}'))
              : jobsProvider.jobs == null || jobsProvider.jobs!.isEmpty
                  ? const Center(child: Text('No jobs found.'))
                  : ListView.builder(
                      itemCount: jobsProvider.jobs!.length,
                      padding: const EdgeInsets.all(16),
                      itemBuilder: (context, index) {
                        final job = jobsProvider.jobs![index];
                        return _buildJobCard(job);
                      },
                    ),
    );
  }

  Widget _buildJobCard(Job job) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: (job.employerLogo != null && job.employerLogo!.isNotEmpty)
                  ? Image.network(job.employerLogo!, height: 32, width: 32)
                  : const Icon(Icons.business, size: 32),
              title: Text(job.title,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              subtitle: Text('${job.employerName} • ${job.jobType}'),
            ),
            const SizedBox(height: 8),
            Text(job.summary, maxLines: 3, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 8),
            Text('Qualifications:', style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(job.qualifications ?? ''),
            const SizedBox(height: 4),
            Text('Responsibilities:', style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(job.responsibilities ?? ''),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: () async => {
                      context.push('/courses', extra: job.id),
                    },
                    icon: const Icon(Icons.library_books),
                    label: const Text('Show Courses '),
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: () => _launchURL(job.jobLink),
                    icon: const Icon(Icons.open_in_new),
                    label: const Text('Apply'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }
}
