/// Personal information model for the portfolio owner.
class PersonalInfo {
  final String name;
  final String tagline;
  final String summary;
  final String resumeUrl;
  final String profilePhotoUrl;
  final String email;
  final String githubLink;
  final String linkedinLink;

  const PersonalInfo({
    required this.name,
    required this.tagline,
    required this.summary,
    required this.resumeUrl,
    required this.profilePhotoUrl,
    required this.email,
    required this.githubLink,
    required this.linkedinLink,
  });

  factory PersonalInfo.fromJson(Map<String, dynamic> json) {
    return PersonalInfo(
      name: json['name'] as String? ?? '',
      tagline: json['tagline'] as String? ?? '',
      summary: json['summary'] as String? ?? '',
      resumeUrl: json['resume_url'] as String? ?? '',
      profilePhotoUrl: json['profile_photo_url'] as String? ?? '',
      email: json['email'] as String? ?? '',
      githubLink: json['github_link'] as String? ?? '',
      linkedinLink: json['linkedin_link'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'tagline': tagline,
      'summary': summary,
      'resume_url': resumeUrl,
      'profile_photo_url': profilePhotoUrl,
      'email': email,
      'github_link': githubLink,
      'linkedin_link': linkedinLink,
    };
  }
}
