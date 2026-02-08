import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/widgets.dart';

/// Experience Section - Timeline
/// Vertical timeline with connected dots and expandable cards.
class ExperienceSection extends StatelessWidget {
  final List<Experience>? experiences;
  final bool isLoading;

  const ExperienceSection({
    super.key,
    this.experiences,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SectionWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            title: 'Experience',
            subtitle: 'Mission Log // Career Timeline',
            accentColor: AppTheme.neonCyan,
          ),
          if (isLoading)
            _buildLoadingState()
          else if (experiences != null)
            _buildTimeline(context)
          else
            const SizedBox(height: 200),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return Column(
      children: List.generate(
        2,
        (index) => Padding(
          padding: const EdgeInsets.only(bottom: 24),
          child: ShimmerCard(height: 200),
        ),
      ),
    );
  }

  Widget _buildTimeline(BuildContext context) {
    return Column(
      children: List.generate(experiences!.length, (index) {
        final exp = experiences![index];
        return TimelineItem(
          isCurrent: exp.isCurrent,
          isFirst: index == 0,
          isLast: index == experiences!.length - 1,
          highlightStat: exp.highlightStat,
          child: _buildExperienceCard(context, exp, index),
        );
      }),
    );
  }

  Widget _buildExperienceCard(BuildContext context, Experience exp, int index) {
    return GlassmorphicCard(
          borderColor: exp.isCurrent ? AppTheme.serverGreen : AppTheme.neonCyan,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Current badge
                        if (exp.isCurrent)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            margin: const EdgeInsets.only(bottom: 8),
                            decoration: BoxDecoration(
                              color: AppTheme.serverGreen.withValues(
                                alpha: 0.2,
                              ),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(
                                color: AppTheme.serverGreen.withValues(
                                  alpha: 0.5,
                                ),
                              ),
                            ),
                            child: const Text(
                              'CURRENT',
                              style: TextStyle(
                                color: AppTheme.serverGreen,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                              ),
                            ),
                          ),
                        // Role
                        Text(
                          exp.role,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 4),
                        // Company
                        Text(
                          exp.company,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: AppTheme.neonCyan,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ],
                    ),
                  ),
                  // Date
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceMedium,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      exp.dateRange,
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(fontFamily: 'monospace'),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Description points
              ...exp.descriptionPoints.map(
                (point) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(top: 8),
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppTheme.neonCyan.withValues(alpha: 0.7),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          point,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        )
        .animate()
        .fadeIn(
          duration: 400.ms,
          delay: Duration(milliseconds: index * 150),
        )
        .slideX(
          begin: 0.1,
          curve: Curves.easeOutCubic,
          delay: Duration(milliseconds: index * 150),
        );
  }
}
