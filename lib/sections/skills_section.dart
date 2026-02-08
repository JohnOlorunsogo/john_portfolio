import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/widgets.dart';

/// Skills Section - "The Stack / Skills Matrix"
/// Displays skills as a server rack visualization with boot sequence animation.
class SkillsSection extends StatefulWidget {
  final List<Skill>? skills;
  final bool isLoading;

  const SkillsSection({super.key, this.skills, this.isLoading = false});

  @override
  State<SkillsSection> createState() => _SkillsSectionState();
}

class _SkillsSectionState extends State<SkillsSection> {
  bool _isVisible = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return VisibilityDetector(
      key: const Key('skills-section'),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.3 && !_isVisible) {
          setState(() => _isVisible = true);
        }
      },
      child: Container(
        color: AppTheme.surfaceMedium.withValues(alpha: 0.5),
        child: SectionWrapper(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(
                title: 'The Stack',
                subtitle: 'Skills Matrix // System Proficiency',
                accentColor: AppTheme.neonCyan,
              ),
              if (widget.isLoading)
                _buildLoadingState()
              else if (_isVisible && widget.skills != null)
                _buildSkillsGrid(isMobile)
              else
                const SizedBox(height: 300),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Column(
      children: [
        ShimmerCard(height: 200),
        SizedBox(height: 24),
        ShimmerCard(height: 200),
      ],
    );
  }

  Widget _buildSkillsGrid(bool isMobile) {
    // Group skills by category
    final groupedSkills = <String, List<Skill>>{};
    for (final skill in widget.skills!) {
      groupedSkills.putIfAbsent(skill.category, () => []).add(skill);
    }

    final categories = groupedSkills.keys.toList();

    if (isMobile) {
      return Column(
        children: List.generate(categories.length, (index) {
          final category = categories[index];
          final skills = groupedSkills[category]!;
          return Padding(
            padding: const EdgeInsets.only(bottom: 40),
            child: _buildCategoryCard(category, skills, index),
          );
        }),
      );
    }

    // Desktop: 2-column grid
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            children: categories
                .asMap()
                .entries
                .where((e) => e.key % 2 == 0)
                .map(
                  (e) => Padding(
                    padding: const EdgeInsets.only(bottom: 40),
                    child: _buildCategoryCard(
                      e.value,
                      groupedSkills[e.value]!,
                      e.key,
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(width: 40),
        Expanded(
          child: Column(
            children: categories
                .asMap()
                .entries
                .where((e) => e.key % 2 == 1)
                .map(
                  (e) => Padding(
                    padding: const EdgeInsets.only(bottom: 40),
                    child: _buildCategoryCard(
                      e.value,
                      groupedSkills[e.value]!,
                      e.key,
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryCard(
    String category,
    List<Skill> skills,
    int categoryIndex,
  ) {
    final isCloudDevOps =
        category.toLowerCase().contains('cloud') ||
        category.toLowerCase().contains('devops');

    return GlassmorphicCard(
          borderColor: isCloudDevOps ? AppTheme.neonCyan : AppTheme.serverGreen,
          child: SkillCategory(
            category: category,
            skills: skills
                .map(
                  (s) => SkillData(
                    name: s.skillName,
                    proficiency: s.proficiency,
                    iconName: s.iconName,
                  ),
                )
                .toList(),
            animationDelay: Duration(milliseconds: categoryIndex * 200),
          ),
        )
        .animate()
        .fadeIn(
          duration: 400.ms,
          delay: Duration(milliseconds: categoryIndex * 100),
        )
        .slideY(
          begin: 0.1,
          curve: Curves.easeOutCubic,
          delay: Duration(milliseconds: categoryIndex * 100),
        );
  }
}
