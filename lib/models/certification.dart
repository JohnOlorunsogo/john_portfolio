/// Certification model for awards and credentials.
class Certification {
  final String id;
  final String name;
  final String issuer;
  final String imageUrl;
  final int year;
  final bool isGrandPrize;

  const Certification({
    required this.id,
    required this.name,
    required this.issuer,
    required this.imageUrl,
    required this.year,
    this.isGrandPrize = false,
  });

  factory Certification.fromJson(Map<String, dynamic> json, {String? id}) {
    return Certification(
      id: id ?? json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      issuer: json['issuer'] as String? ?? '',
      imageUrl: json['image_url'] as String? ?? '',
      year: json['year'] as int? ?? 0,
      isGrandPrize: json['is_grand_prize'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'issuer': issuer,
      'image_url': imageUrl,
      'year': year,
      'is_grand_prize': isGrandPrize,
    };
  }
}
