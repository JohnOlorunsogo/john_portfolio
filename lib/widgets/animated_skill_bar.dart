import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';

/// An animated skill bar that fills up like a system boot sequence.
class AnimatedSkillBar extends StatelessWidget {
  final String skillName;
  final int proficiency;
  final String? iconName;
  final bool isCloudDevOps;
  final Duration delay;

  const AnimatedSkillBar({
    super.key,
    required this.skillName,
    required this.proficiency,
    this.iconName,
    this.isCloudDevOps = true,
    this.delay = Duration.zero,
  });

  @override
  Widget build(BuildContext context) {
    final color = isCloudDevOps ? AppTheme.neonCyan : AppTheme.serverGreen;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Icon(
                      _getIconForSkill(iconName ?? skillName),
                      size: 14,
                      color: color,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    skillName,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: AppTheme.textPrimary,
                    ),
                  ),
                ],
              ),
              Text(
                '$proficiency%',
                style: TextStyle(
                  color: color,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'monospace',
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            height: 8,
            decoration: BoxDecoration(
              color: AppTheme.surfaceMedium,
              borderRadius: BorderRadius.circular(4),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Stack(
                  children: [
                    // Animated fill
                    Container(
                          width: constraints.maxWidth * (proficiency / 100),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            gradient: LinearGradient(
                              colors: [color, color.withValues(alpha: 0.7)],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: color.withValues(alpha: 0.5),
                                blurRadius: 8,
                              ),
                            ],
                          ),
                        )
                        .animate(delay: delay)
                        .scaleX(
                          begin: 0,
                          end: 1,
                          duration: 600.ms,
                          curve: Curves.easeOutCubic,
                          alignment: Alignment.centerLeft,
                        )
                        .shimmer(
                          delay: delay + 600.ms,
                          duration: 1000.ms,
                          color: Colors.white.withValues(alpha: 0.3),
                        ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconForSkill(String name) {
    final lower = name.toLowerCase();
    if (lower.contains('flutter')) return Icons.flutter_dash;
    if (lower.contains('dart')) return Icons.code;
    if (lower.contains('kubernetes') || lower.contains('k8s')) return Icons.hub;
    if (lower.contains('docker')) return Icons.inventory_2;
    if (lower.contains('cloud') ||
        lower.contains('gcp') ||
        lower.contains('azure')) {
      return Icons.cloud;
    }
    if (lower.contains('python')) {
      return Icons.terminal;
    }
    if (lower.contains('firebase')) {
      return Icons.local_fire_department;
    }
    if (lower.contains('ansible') || lower.contains('terraform')) {
      return Icons.settings;
    }
    if (lower.contains('ci') || lower.contains('cd')) {
      return Icons.loop;
    }
    if (lower.contains('sql') ||
        lower.contains('mongo') ||
        lower.contains('postgre')) {
      return Icons.storage;
    }
    if (lower.contains('go')) {
      return Icons.speed;
    }
    if (lower.contains('javascript') || lower.contains('typescript')) {
      return Icons.javascript;
    }
    if (lower.contains('api') || lower.contains('fast')) {
      return Icons.api;
    }
    return Icons.code;
  }
}

/// A skill category section with multiple skill bars.
class SkillCategory extends StatelessWidget {
  final String category;
  final List<SkillData> skills;
  final Duration animationDelay;

  const SkillCategory({
    super.key,
    required this.category,
    required this.skills,
    this.animationDelay = Duration.zero,
  });

  @override
  Widget build(BuildContext context) {
    final isCloudDevOps =
        category.toLowerCase().contains('cloud') ||
        category.toLowerCase().contains('devops');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 4,
              height: 24,
              decoration: BoxDecoration(
                color: isCloudDevOps ? AppTheme.neonCyan : AppTheme.serverGreen,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              category.toUpperCase(),
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: isCloudDevOps ? AppTheme.neonCyan : AppTheme.serverGreen,
                letterSpacing: 2,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ...List.generate(skills.length, (index) {
          final skill = skills[index];
          return AnimatedSkillBar(
            skillName: skill.name,
            proficiency: skill.proficiency,
            iconName: skill.iconName,
            isCloudDevOps: isCloudDevOps,
            delay: animationDelay + Duration(milliseconds: 100 * index),
          );
        }),
      ],
    );
  }
}

/// Simple data class for skill information.
class SkillData {
  final String name;
  final int proficiency;
  final String? iconName;

  const SkillData({
    required this.name,
    required this.proficiency,
    this.iconName,
  });
}
