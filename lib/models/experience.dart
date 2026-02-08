/// Experience model for work history timeline.
class Experience {
  final String id;
  final String company;
  final String role;
  final DateTime startDate;
  final DateTime? endDate;
  final List<String> descriptionPoints;
  final bool isCurrent;
  final String? highlightStat;

  const Experience({
    required this.id,
    required this.company,
    required this.role,
    required this.startDate,
    this.endDate,
    required this.descriptionPoints,
    required this.isCurrent,
    this.highlightStat,
  });

  factory Experience.fromJson(Map<String, dynamic> json, {String? id}) {
    return Experience(
      id: id ?? json['id'] as String? ?? '',
      company: json['company'] as String? ?? '',
      role: json['role'] as String? ?? '',
      startDate: _parseDate(json['start_date']),
      endDate: json['end_date'] != null ? _parseDate(json['end_date']) : null,
      descriptionPoints: List<String>.from(json['description_points'] ?? []),
      isCurrent: json['is_current'] as bool? ?? false,
      highlightStat: json['highlight_stat'] as String?,
    );
  }

  static DateTime _parseDate(dynamic date) {
    if (date is DateTime) return date;
    if (date is String) return DateTime.parse(date);
    return DateTime.now();
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'company': company,
      'role': role,
      'start_date': startDate.toIso8601String(),
      'end_date': endDate?.toIso8601String(),
      'description_points': descriptionPoints,
      'is_current': isCurrent,
      'highlight_stat': highlightStat,
    };
  }

  String get dateRange {
    final start = '${_monthName(startDate.month)} ${startDate.year}';
    if (isCurrent) return '$start - Present';
    if (endDate != null) {
      final end = '${_monthName(endDate!.month)} ${endDate!.year}';
      return '$start - $end';
    }
    return start;
  }

  static String _monthName(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[month - 1];
  }
}
