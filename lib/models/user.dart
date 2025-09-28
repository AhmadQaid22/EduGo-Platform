class User {
  final String fullName;
  final String email;
  final String role;
  final int followers;
  final int following;
  final String about;
  final List<WorkExperience> workExperience;

  User({
    required this.fullName,
    required this.email,
    required this.role,
    this.followers = 0,
    this.following = 0,
    this.about = '',
    this.workExperience = const [],
  });
}

class WorkExperience {
  final String period;
  final String institution;
  final String description;

  WorkExperience({
    required this.period,
    required this.institution,
    required this.description,
  });
}
