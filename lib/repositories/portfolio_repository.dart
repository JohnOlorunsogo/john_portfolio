import '../models/models.dart';

/// Abstract repository interface for portfolio data.
/// This allows swapping between Static (local) and remote implementations.
abstract class PortfolioRepository {
  /// Fetch personal information (single document).
  Future<PersonalInfo> getPersonalInfo();

  /// Fetch all skills.
  Future<List<Skill>> getSkills();

  /// Fetch all work experiences, ordered by start date descending.
  Future<List<Experience>> getExperiences();

  /// Fetch all projects.
  Future<List<Project>> getProjects();

  /// Fetch all certifications.
  Future<List<Certification>> getCertifications();

  /// Submit a contact message.
  Future<void> submitContactMessage(ContactMessage message);
}
