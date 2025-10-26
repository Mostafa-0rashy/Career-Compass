import 'package:career_compass_flutter/features/assessment/presentation/providers/assesment_provider.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 600) {
          return const _MobileDashboard();
        } else {
          return const Center(child: Text("Tablet/Desktop View Coming Soon"));
        }
      },
    );
  }
}

class _DashboardBody extends StatelessWidget {
  const _DashboardBody();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 600) {
          return const _MobileDashboard();
        } else {
          // Handle wider screens (tablet/desktop)
          return const Center(child: Text("Tablet/Desktop View Coming Soon"));
        }
      },
    );
  }
}

class _MobileDashboard extends StatelessWidget {
  const _MobileDashboard();

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _WelcomeCard(),
          SizedBox(height: 16),
          _ProgressOverview(),
          SizedBox(height: 16),
          _QuickActions(),
          SizedBox(height: 16),
          _RecentActivity(),
        ],
      ),
    );
  }
}

class _WelcomeCard extends StatefulWidget {
  const _WelcomeCard();

  @override
  State<_WelcomeCard> createState() => _WelcomeCardState();
}

class _WelcomeCardState extends State<_WelcomeCard> {
  bool allAssessmentsCompleted = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadAssessmentStatus();
    });
  }

  Future<void> _loadAssessmentStatus() async {
    final provider = Provider.of<AssessmentProvider>(context, listen: false);
    try {
      final result = await provider.checkAllAssessments();
      setState(() {
        allAssessmentsCompleted = result;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading assessment status: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: theme.colorScheme.primaryContainer,
                  child: Icon(
                    Icons.person,
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome back',
                        style: theme.textTheme.headlineSmall,
                      ),
                      Text(
                        'Ready to advance your career?',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            if (allAssessmentsCompleted == false)
              Text('Complete your assessments to unlock personalized career guidance.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              )
            else if (allAssessmentsCompleted == true)
              Text(
                'You have completed all assessments!',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              )
            else
              Text(
                'Complete your assessments to unlock personalized career guidance.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            const SizedBox(height: 16),
            if (allAssessmentsCompleted)
              Container(
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text('Completed', style: TextStyle(fontSize: 18, color: Colors.white)),
              )
            else
              FilledButton.icon(
                onPressed: () {
                  context.push('/assessment');
                },
                icon: const Icon(Icons.quiz),
                label: const Text('Take Assessment'),
              ),
          ],
        ),
      ),
    );
  }
}

class _ProgressOverview extends StatelessWidget {
  const _ProgressOverview();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Progress Overview',
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: PieChart(
                PieChartData(
                  sections: [
                    PieChartSectionData(
                      value: 40,
                      title: '40%',
                      color: theme.colorScheme.primary,
                      radius: 60,
                    ),
                    PieChartSectionData(
                      value: 30,
                      title: '30%',
                      color: theme.colorScheme.secondary,
                      radius: 60,
                    ),
                    PieChartSectionData(
                      value: 20,
                      title: '20%',
                      color: theme.colorScheme.tertiary,
                      radius: 60,
                    ),
                    PieChartSectionData(
                      value: 10,
                      title: '10%',
                      color: theme.colorScheme.surfaceContainerHighest,
                      radius: 60,
                    ),
                  ],
                  centerSpaceRadius: 40,
                  sectionsSpace: 2,
                ),
              ),
            ),
            const SizedBox(height: 16),
            _buildLegendItem(context, 'Skills Completed', theme.colorScheme.primary),
            _buildLegendItem(context, 'In Progress', theme.colorScheme.secondary),
            _buildLegendItem(context, 'Planned', theme.colorScheme.tertiary),
            _buildLegendItem(context, 'Not Started', theme.colorScheme.surfaceContainerHighest),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(BuildContext context, String label, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quick Actions',
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _buildActionTile(
              context,
              icon: Icons.quiz_outlined,
              title: 'Career Assessment',
              subtitle: 'Discover your strengths',
              onTap: () { context.push('/assessment'); },
            ),
            _buildActionTile(
              context,
              icon: Icons.explore_outlined,
              title: 'Explore Careers',
              subtitle: 'Find new opportunities',
              onTap: () { context.push('/potential-jobs'); },
            ),
            _buildActionTile(
              context,
              icon: Icons.school_outlined,
              title: 'Learning Path',
              subtitle: 'Continue your education',
              onTap: () {context.push('/all-courses'); },
            ),
            _buildActionTile(
              context,
              icon: Icons.work_outline,
              title: 'Job Search',
              subtitle: 'Find your next role',
              onTap: () { context.push('/jobs'); },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}

class _RecentActivity extends StatelessWidget {
  const _RecentActivity();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Recent Activity',
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _buildActivityItem(
              context,
              'Completed JavaScript Fundamentals',
              '2 hours ago',
              Icons.check_circle,
              theme.colorScheme.primary,
            ),
            _buildActivityItem(
              context,
              'Started React Development Course',
              '1 day ago',
              Icons.play_circle,
              theme.colorScheme.secondary,
            ),
            _buildActivityItem(
              context,
              'Updated Career Profile',
              '3 days ago',
              Icons.edit,
              theme.colorScheme.tertiary,
            ),
            _buildActivityItem(
              context,
              'Took Career Assessment',
              '1 week ago',
              Icons.quiz,
              theme.colorScheme.outline,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityItem(
    BuildContext context,
    String title,
    String time,
    IconData icon,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Text(
                  time,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
