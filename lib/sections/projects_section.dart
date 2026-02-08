import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/widgets.dart';

/// Projects Section - "Deployments"
/// Masonry grid with hover effects and tech stack reveals.
class ProjectsSection extends StatelessWidget {
  final List<Project>? projects;
  final bool isLoading;

  const ProjectsSection({super.key, this.projects, this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    return SectionWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            title: 'Projects',
            subtitle: 'Deployments // Featured Work',
            accentColor: AppTheme.serverGreen,
          ),
          if (isLoading)
            _buildLoadingState()
          else if (projects != null)
            _buildProjectsGrid(context)
          else
            const SizedBox(height: 300),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return MasonryGridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 24,
      crossAxisSpacing: 24,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 4,
      itemBuilder: (_, index) =>
          ShimmerCard(height: index % 2 == 0 ? 280 : 320),
    );
  }

  Widget _buildProjectsGrid(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return MasonryGridView.count(
      crossAxisCount: isMobile ? 1 : 2,
      mainAxisSpacing: 24,
      crossAxisSpacing: 24,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: projects!.length,
      itemBuilder: (context, index) {
        return _ProjectCard(project: projects![index], index: index);
      },
    );
  }
}

class _ProjectCard extends StatefulWidget {
  final Project project;
  final int index;

  const _ProjectCard({required this.project, required this.index});

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final project = widget.project;

    return GlassmorphicCard(
          padding: EdgeInsets.zero,
          borderColor: _getColorForType(project.type),
          onTap: () => _handleTap(project),
          child: MouseRegion(
            onEnter: (_) => setState(() => _isHovered = true),
            onExit: (_) => setState(() => _isHovered = false),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Thumbnail area
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  child: Stack(
                    children: [
                      // Thumbnail placeholder
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        height: 160,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              _getColorForType(
                                project.type,
                              ).withValues(alpha: 0.3),
                              _getColorForType(
                                project.type,
                              ).withValues(alpha: 0.1),
                            ],
                          ),
                        ),
                        child: Center(
                          child: AnimatedScale(
                            duration: const Duration(milliseconds: 300),
                            scale: _isHovered ? 1.1 : 1.0,
                            child: Icon(
                              _getIconForType(project.type),
                              size: 60,
                              color: _getColorForType(
                                project.type,
                              ).withValues(alpha: 0.5),
                            ),
                          ),
                        ),
                      ),
                      // Dark overlay on hover
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        height: 160,
                        color: _isHovered
                            ? Colors.black.withValues(alpha: 0.4)
                            : Colors.transparent,
                      ),
                      // Tech stack slide-up on hover
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: AnimatedSlide(
                          duration: const Duration(milliseconds: 300),
                          offset: _isHovered ? Offset.zero : const Offset(0, 1),
                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 300),
                            opacity: _isHovered ? 1.0 : 0.0,
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                  colors: [
                                    Colors.black.withValues(alpha: 0.8),
                                    Colors.transparent,
                                  ],
                                ),
                              ),
                              child: TechChipGroup(
                                techs: project.techStack,
                                maxVisible: 4,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Content
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Type badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: _getColorForType(
                            project.type,
                          ).withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          project.type.toUpperCase(),
                          style: TextStyle(
                            color: _getColorForType(project.type),
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Title
                      Text(
                        project.title,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      // Description
                      Text(
                        project.description,
                        style: Theme.of(context).textTheme.bodyMedium,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 16),
                      // Links
                      Row(
                        children: [
                          if (project.githubUrl != null)
                            _buildLinkButton(
                              icon: Icons.code,
                              label: 'Code',
                              onTap: () => _launchUrl(project.githubUrl!),
                            ),
                          if (project.githubUrl != null &&
                              project.liveUrl != null)
                            const SizedBox(width: 12),
                          if (project.liveUrl != null)
                            _buildLinkButton(
                              icon: Icons.launch,
                              label: 'Live',
                              onTap: () => _launchUrl(project.liveUrl!),
                              primary: true,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        )
        .animate()
        .fadeIn(
          duration: 400.ms,
          delay: Duration(milliseconds: widget.index * 100),
        )
        .slideY(
          begin: 0.1,
          curve: Curves.easeOutCubic,
          delay: Duration(milliseconds: widget.index * 100),
        );
  }

  Widget _buildLinkButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool primary = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: primary
              ? AppTheme.neonCyan.withValues(alpha: 0.2)
              : AppTheme.surfaceMedium,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: primary
                ? AppTheme.neonCyan.withValues(alpha: 0.5)
                : AppTheme.cardBorder,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: primary ? AppTheme.neonCyan : AppTheme.textSecondary,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: primary ? AppTheme.neonCyan : AppTheme.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getColorForType(String type) {
    switch (type.toLowerCase()) {
      case 'mobile':
        return AppTheme.serverGreen;
      case 'infrastructure':
      case 'infra':
        return AppTheme.neonCyan;
      case 'iot':
        return AppTheme.warningOrange;
      case 'enterprise':
        return const Color(0xFF9D4EDD);
      default:
        return AppTheme.neonCyan;
    }
  }

  IconData _getIconForType(String type) {
    switch (type.toLowerCase()) {
      case 'mobile':
        return Icons.phone_android;
      case 'infrastructure':
      case 'infra':
        return Icons.dns;
      case 'iot':
        return Icons.sensors;
      case 'enterprise':
        return Icons.business;
      default:
        return Icons.code;
    }
  }

  void _handleTap(Project project) {
    if (project.liveUrl != null) {
      _launchUrl(project.liveUrl!);
    } else if (project.githubUrl != null) {
      _launchUrl(project.githubUrl!);
    }
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
