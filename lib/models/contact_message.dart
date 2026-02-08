/// Contact message model for form submissions.
class ContactMessage {
  final String? id;
  final String name;
  final String email;
  final String message;
  final DateTime timestamp;

  const ContactMessage({
    this.id,
    required this.name,
    required this.email,
    required this.message,
    required this.timestamp,
  });

  factory ContactMessage.fromJson(Map<String, dynamic> json, {String? id}) {
    return ContactMessage(
      id: id ?? json['id'] as String?,
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      message: json['message'] as String? ?? '',
      timestamp: json['timestamp'] != null
          ? DateTime.parse(json['timestamp'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'message': message,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}
