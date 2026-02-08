import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';

/// A section header with animated underline.
class SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Color accentColor;

  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.accentColor = AppTheme.neonCyan,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Glowing line accent
        Container(
          width: 60,
          height: 4,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2),
            color: accentColor,
            boxShadow: [
              BoxShadow(
                color: accentColor.withValues(alpha: 0.5),
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
        ).animate().scaleX(
          begin: 0,
          duration: 400.ms,
          curve: Curves.easeOutCubic,
          alignment: Alignment.centerLeft,
        ),
        const SizedBox(height: 16),
        Text(
              title.toUpperCase(),
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                fontSize: isMobile ? 28 : 36,
                letterSpacing: 2,
              ),
            )
            .animate()
            .fadeIn(duration: 400.ms)
            .slideX(begin: -0.1, curve: Curves.easeOutCubic),
        if (subtitle != null) ...[
          const SizedBox(height: 12),
          Text(
                subtitle!,
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(color: AppTheme.textSecondary),
              )
              .animate(delay: 100.ms)
              .fadeIn(duration: 400.ms)
              .slideX(begin: -0.05, curve: Curves.easeOutCubic),
        ],
        const SizedBox(height: 48),
      ],
    );
  }
}

/// A section wrapper with consistent padding.
class SectionWrapper extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;
  final EdgeInsets? padding;

  const SectionWrapper({
    super.key,
    required this.child,
    this.backgroundColor,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;
    final isTablet =
        MediaQuery.of(context).size.width >= 768 &&
        MediaQuery.of(context).size.width < 1200;

    return Container(
      width: double.infinity,
      color: backgroundColor,
      padding:
          padding ??
          EdgeInsets.symmetric(
            horizontal: isMobile
                ? 20
                : isTablet
                ? 40
                : 80,
            vertical: 80,
          ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: child,
        ),
      ),
    );
  }
}
