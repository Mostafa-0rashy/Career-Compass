class User {
   String? email;
   String? pass;
   String? yearOfStudy;
   String? major;
   int? expectedGradYear;
   String? collegeName;
   double? gpa;
   List<String>? careerInterests;
   List<String>? currentSkills;
   String? countryCode;

  User({
    this.email,
    this.pass,
    this.yearOfStudy,
    this.major,
    this.expectedGradYear,
    this.collegeName,
    this.gpa,
    this.currentSkills,
    this.careerInterests,
    this.countryCode,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      email: json['email'],
      pass: json['pass'],
      yearOfStudy: json['yearOfStudy'],
      major: json['major'],
      expectedGradYear: json['expectedGradYear'] as int,
      collegeName: json['collegeName'],
      gpa: json['gpa'] != null ? (json['gpa'] as num).toDouble() : null,
      currentSkills: List<String>.from(json['currentSkills'] ?? []),
      careerInterests: List<String>.from(json['careerInterests'] ?? []),
      countryCode: json['Country'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'pass': pass,
      'yearOfStudy': yearOfStudy,
      'major': major,
      'expectedGradYear': expectedGradYear,
      'collegeName': collegeName,
      'gpa': gpa,
      'currentSkills': currentSkills,
      'careerInterests': careerInterests,
      'Country': countryCode,
    };
  }
}
