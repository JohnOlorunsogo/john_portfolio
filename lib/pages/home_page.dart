import 'package:flutter/material.dart';
import '../models/models.dart';
import '../repositories/portfolio_repository.dart';
import '../sections/sections.dart';
import '../theme/app_theme.dart';
import '../widgets/widgets.dart';

/// Main home page assembling all portfolio sections.
/// Single-page scrolling layout with constellation background.
class HomePage extends StatefulWidget {
  final PortfolioRepository repository;

  const HomePage({super.key, required this.repository});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  PersonalInfo? _personalInfo;
  List<Skill>? _skills;
  List<Experience>? _experiences;
  List<Project>? _projects;
  List<Certification>? _certifications;

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    // Fetch all data in parallel
    final results = await Future.wait([
      widget.repository.getPersonalInfo(),
      widget.repository.getSkills(),
      widget.repository.getExperiences(),
      widget.repository.getProjects(),
      widget.repository.getCertifications(),
    ]);

    if (mounted) {
      setState(() {
        _personalInfo = results[0] as PersonalInfo;
        _skills = results[1] as List<Skill>;
        _experiences = results[2] as List<Experience>;
        _projects = results[3] as List<Project>;
        _certifications = results[4] as List<Certification>;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.deepSpaceBlue,
      body: ConstellationBackground(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Navigation bar
              _buildNavBar(context),

              // Hero Section
              HeroSection(personalInfo: _personalInfo, isLoading: _isLoading),

              // Skills Section
              SkillsSection(skills: _skills, isLoading: _isLoading),

              // Experience Section
              ExperienceSection(
                experiences: _experiences,
                isLoading: _isLoading,
              ),

              // Certifications Section
              CertificationsSection(
                certifications: _certifications,
                isLoading: _isLoading,
              ),

              // Projects Section
              ProjectsSection(projects: _projects, isLoading: _isLoading),

              // Contact Section
              ContactSection(repository: widget.repository),

              // Footer
              _buildFooter(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavBar(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 80,
        vertical: 20,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo
          Row(
            children: [
              Image.asset(
                'assets/icons/john_logo.png',
                width: 40,
                height: 40,
                fit: BoxFit.contain,
              ),
              if (!isMobile) ...[
                const SizedBox(width: 12),
                Text(
                  'JOHN OLORUNSOGO',
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(letterSpacing: 2),
                ),
              ],
            ],
          ),

          // Navigation links (desktop only)
          if (!isMobile)
            Row(
              children: [
                _buildNavLink('Skills'),
                _buildNavLink('Experience'),
                _buildNavLink('Projects'),
                _buildNavLink('Contact'),
              ],
            ),

          // Menu button (mobile only)
          if (isMobile)
            IconButton(
              icon: const Icon(Icons.menu, color: AppTheme.neonCyan),
              onPressed: () => _showMobileMenu(context),
            ),
        ],
      ),
    );
  }

  Widget _buildNavLink(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextButton(
        onPressed: () {
          // Scroll to section logic would go here
        },
        child: Text(
          label.toUpperCase(),
          style: const TextStyle(
            color: AppTheme.textSecondary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.5,
          ),
        ),
      ),
    );
  }

  void _showMobileMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.surfaceMedium,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildMobileNavItem('Skills', Icons.code),
            _buildMobileNavItem('Experience', Icons.work),
            _buildMobileNavItem('Projects', Icons.folder),
            _buildMobileNavItem('Contact', Icons.email),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileNavItem(String label, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.neonCyan),
      title: Text(label, style: const TextStyle(color: AppTheme.textPrimary)),
      onTap: () {
        Navigator.pop(context);
        // Scroll to section logic would go here
      },
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      child: Column(
        children: [
          const Divider(color: AppTheme.cardBorder),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '© ${DateTime.now().year} John Olorunsogo',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(width: 8),
              Container(
                width: 4,
                height: 4,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppTheme.neonCyan,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Built with Flutter',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppTheme.neonCyan),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Deployed from the Command Deck 🚀',
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(fontFamily: 'monospace'),
          ),
        ],
      ),
    );
  }
}
