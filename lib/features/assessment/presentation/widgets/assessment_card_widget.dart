import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:career_compass_flutter/features/assessment/presentation/providers/assesment_provider.dart';

class AssessmentCard extends StatefulWidget {
  final String title;
  final String description;
  final String duration;
  final IconData icon;
  final Color iconColor;
  final String? path;
  final String assessmentType;

  const AssessmentCard({
    Key? key,
    required this.title,
    required this.description,
    required this.duration,
    required this.icon,
    required this.iconColor,
    required this.assessmentType,
    this.path,
  }) : super(key: key);

  @override
  State<AssessmentCard> createState() => _AssessmentCardState();
}

class _AssessmentCardState extends State<AssessmentCard> {
  bool? done;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkStatus());
  }

 Future<void> _checkStatus() async {
  final provider = Provider.of<AssessmentProvider>(context, listen: false);
  try {
    final status = await provider.checkDoneAssessment(assessmentType: widget.assessmentType);
    if (!mounted) return; 
    setState(() {
      done = status;
      isLoading = false;
    });
  } catch (e) {
    print('Error checking assessment status: $e');
    if (!mounted) return; 
    setState(() {
      done = false;
      isLoading = false;
    });
  }
}


  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      margin: EdgeInsets.zero,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: widget.iconColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(widget.icon, color: Colors.white, size: 30),
            ),
            SizedBox(height: 16),
            Text(widget.title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(widget.description, style: TextStyle(fontSize: 16, color: Colors.grey[600])),
            SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.schedule, color: Colors.grey[500], size: 20),
                SizedBox(width: 8),
                Text(widget.duration, style: TextStyle(fontSize: 14, color: Colors.grey[500])),
              ],
            ),
            SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: isLoading
                  ? Center(child: CircularProgressIndicator())
                  : done == true
                      ? Container(
                          alignment: Alignment.center,
                          padding: EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text('Completed',
                              style: TextStyle(fontSize: 18, color: Colors.white)),
                        )
                      : ElevatedButton(
                          onPressed: () {
                            _checkStatus();
                            context.push(widget.path ?? '/assessment/${widget.assessmentType}');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            padding: EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text('Start Assessment',
                              style: TextStyle(fontSize: 18, color: Colors.white)),
                        ),
            ),
          ],
        ),
      ),
    );
  }
}
