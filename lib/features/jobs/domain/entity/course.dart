class Course {
  final String title;
  final String provider;
  final String url;
  final String description;
  final List<String> skillsCovered;
  bool completed = false; // Added to track completion status
  Course({
    required this.title,
    required this.provider,
    required this.url,
    required this.description,
    required this.skillsCovered,
    this.completed = false, // Default to not completed
  });


  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      title: json['title'] as String,
      provider: json['provider'] as String,
      url: json['url'] as String,
      description: json['description'] as String,
      skillsCovered: List<String>.from(json['skillsCovered'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'provider': provider,
      'url': url,
      'description': description,
      'skillsCovered': skillsCovered,
    };
  }
}
