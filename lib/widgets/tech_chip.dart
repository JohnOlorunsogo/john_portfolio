import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// A tech stack chip widget for displaying technology tags.
class TechChip extends StatelessWidget {
  final String label;
  final Color? color;
  final bool small;

  const TechChip({
    super.key,
    required this.label,
    this.color,
    this.small = false,
  });

  @override
  Widget build(BuildContext context) {
    final chipColor = color ?? AppTheme.neonCyan;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: small ? 8 : 12,
        vertical: small ? 4 : 6,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: chipColor.withValues(alpha: 0.15),
        border: Border.all(color: chipColor.withValues(alpha: 0.5), width: 1),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: chipColor,
          fontSize: small ? 10 : 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

/// A row or wrap of tech chips.
class TechChipGroup extends StatelessWidget {
  final List<String> techs;
  final bool wrap;
  final int? maxVisible;

  const TechChipGroup({
    super.key,
    required this.techs,
    this.wrap = true,
    this.maxVisible,
  });

  Color _getColorForTech(String tech) {
    final lowerTech = tech.toLowerCase();
    // Cloud/DevOps technologies - cyan
    if (lowerTech.contains('kubernetes') ||
        lowerTech.contains('k8s') ||
        lowerTech.contains('docker') ||
        lowerTech.contains('gcp') ||
        lowerTech.contains('azure') ||
        lowerTech.contains('aws') ||
        lowerTech.contains('terraform') ||
        lowerTech.contains('ansible')) {
      return AppTheme.neonCyan;
    }
    // Mobile/Frontend - green
    if (lowerTech.contains('flutter') ||
        lowerTech.contains('dart') ||
        lowerTech.contains('react') ||
        lowerTech.contains('ios') ||
        lowerTech.contains('android')) {
      return AppTheme.serverGreen;
    }
    // Backend/Database - orange
    if (lowerTech.contains('python') ||
        lowerTech.contains('fastapi') ||
        lowerTech.contains('sql') ||
        lowerTech.contains('mongo') ||
        lowerTech.contains('firebase') ||
        lowerTech.contains('go')) {
      return AppTheme.warningOrange;
    }
    return AppTheme.neonCyan;
  }

  @override
  Widget build(BuildContext context) {
    final visibleTechs = maxVisible != null && techs.length > maxVisible!
        ? techs.take(maxVisible!).toList()
        : techs;
    final remaining = techs.length - visibleTechs.length;

    final chips = visibleTechs
        .map(
          (tech) =>
              TechChip(label: tech, color: _getColorForTech(tech), small: true),
        )
        .toList();

    if (remaining > 0) {
      chips.add(
        TechChip(label: '+$remaining', color: AppTheme.textMuted, small: true),
      );
    }

    if (wrap) {
      return Wrap(spacing: 8, runSpacing: 8, children: chips);
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: chips
          .map(
            (chip) =>
                Padding(padding: const EdgeInsets.only(right: 8), child: chip),
          )
          .toList(),
    );
  }
}
