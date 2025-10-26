class PotentialJob {
  const PotentialJob({
    required this.id,
    required this.title,
    required this.summary,
    required this.expectedSalary,
    required this.locationType,
  });

  final String id;
  final String title;
  final String expectedSalary; // Changed from int to String
  final List<String> locationType;
  final String summary;

  factory PotentialJob.fromJson(Map<String, dynamic> json) {
    return PotentialJob(
      id: json['id'] as String,
      title: json['title'] as String,
      summary: json['summary'] as String,
      expectedSalary: json['expectedSalary'] as String, // Changed
      locationType: List<String>.from(json['locationType'] as List<dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'summary': summary,
      'expectedSalary': expectedSalary,
      'locationType': locationType,
    };
  }
}
