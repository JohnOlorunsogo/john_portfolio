/// Project model for portfolio showcase items.
class Project {
  final String id;
  final String title;
  final List<String> techStack;
  final String description;
  final String? githubUrl;
  final String? liveUrl;
  final String thumbnailUrl;
  final String type;

  const Project({
    required this.id,
    required this.title,
    required this.techStack,
    required this.description,
    this.githubUrl,
    this.liveUrl,
    required this.thumbnailUrl,
    required this.type,
  });

  factory Project.fromJson(Map<String, dynamic> json, {String? id}) {
    return Project(
      id: id ?? json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      techStack: List<String>.from(json['tech_stack'] ?? []),
      description: json['description'] as String? ?? '',
      githubUrl: json['github_url'] as String?,
      liveUrl: json['live_url'] as String?,
      thumbnailUrl: json['thumbnail_url'] as String? ?? '',
      type: json['type'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'tech_stack': techStack,
      'description': description,
      'github_url': githubUrl,
      'live_url': liveUrl,
      'thumbnail_url': thumbnailUrl,
      'type': type,
    };
  }
}
