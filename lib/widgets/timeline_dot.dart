import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// A dot on the experience timeline.
class TimelineDot extends StatelessWidget {
  final bool isActive;
  final bool isFirst;
  final bool isLast;

  const TimelineDot({
    super.key,
    this.isActive = false,
    this.isFirst = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Top line
        if (!isFirst)
          Container(
            width: 2,
            height: 20,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppTheme.neonCyan.withValues(alpha: 0.3),
                  AppTheme.neonCyan,
                ],
              ),
            ),
          ),
        // Dot
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive ? AppTheme.neonCyan : AppTheme.surfaceMedium,
            border: Border.all(color: AppTheme.neonCyan, width: 2),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: AppTheme.neonCyan.withValues(alpha: 0.5),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ]
                : null,
          ),
        ),
        // Bottom line - stretches to fill available space
        if (!isLast)
          Expanded(
            child: Container(
              width: 2,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppTheme.neonCyan,
                    AppTheme.neonCyan.withValues(alpha: 0.3),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// A full timeline item with dot and content card.
class TimelineItem extends StatefulWidget {
  final Widget child;
  final bool isCurrent;
  final bool isFirst;
  final bool isLast;
  final String? highlightStat;

  const TimelineItem({
    super.key,
    required this.child,
    this.isCurrent = false,
    this.isFirst = false,
    this.isLast = false,
    this.highlightStat,
  });

  @override
  State<TimelineItem> createState() => _TimelineItemState();
}

class _TimelineItemState extends State<TimelineItem> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: widget.isLast ? 0 : 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline indicator with dot and line
          SizedBox(
            width: 36,
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                // Connecting line
                if (!widget.isLast)
                  Positioned(
                    top: 20,
                    bottom: 0,
                    child: Container(
                      width: 2,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            AppTheme.neonCyan,
                            AppTheme.neonCyan.withValues(alpha: 0.1),
                          ],
                        ),
                      ),
                    ),
                  ),
                // The dot itself
                Column(
                  children: [
                    if (!widget.isFirst) const SizedBox(height: 20),
                    Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: widget.isCurrent
                            ? AppTheme.neonCyan
                            : AppTheme.surfaceMedium,
                        border: Border.all(color: AppTheme.neonCyan, width: 2),
                        boxShadow: widget.isCurrent
                            ? [
                                BoxShadow(
                                  color: AppTheme.neonCyan.withValues(
                                    alpha: 0.5,
                                  ),
                                  blurRadius: 10,
                                  spreadRadius: 2,
                                ),
                              ]
                            : null,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Content Card
          Expanded(
            child: MouseRegion(
              onEnter: (_) => setState(() => _isExpanded = true),
              onExit: (_) => setState(() => _isExpanded = false),
              child: AnimatedSize(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                alignment: Alignment.topCenter,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    widget.child,
                    if (widget.highlightStat != null && _isExpanded)
                      Container(
                        margin: const EdgeInsets.only(top: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.neonCyan.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppTheme.neonCyan.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.trending_up,
                              color: AppTheme.neonCyan,
                              size: 20,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              widget.highlightStat!,
                              style: const TextStyle(
                                color: AppTheme.neonCyan,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
