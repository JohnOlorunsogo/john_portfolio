/// Skill model representing technical proficiencies.
class Skill {
  final String id;
  final String category;
  final String skillName;
  final int proficiency;
  final String iconName;

  const Skill({
    required this.id,
    required this.category,
    required this.skillName,
    required this.proficiency,
    required this.iconName,
  });

  factory Skill.fromJson(Map<String, dynamic> json, {String? id}) {
    return Skill(
      id: id ?? json['id'] as String? ?? '',
      category: json['category'] as String? ?? '',
      skillName: json['skill_name'] as String? ?? '',
      proficiency: json['proficiency'] as int? ?? 0,
      iconName: json['icon_name'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category': category,
      'skill_name': skillName,
      'proficiency': proficiency,
      'icon_name': iconName,
    };
  }

  /// Check if this is a Cloud/DevOps skill (cyan border)
  bool get isCloudDevOps =>
      category.toLowerCase().contains('cloud') ||
      category.toLowerCase().contains('devops');

  /// Check if this is a Mobile/Language skill (green border)
  bool get isMobileLang =>
      category.toLowerCase().contains('mobile') ||
      category.toLowerCase().contains('language');
}
