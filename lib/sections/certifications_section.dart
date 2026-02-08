import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/widgets.dart';

/// Certifications Section - "The Trophy Case"
/// Horizontal auto-scrolling carousel with special styling for grand prizes.
class CertificationsSection extends StatefulWidget {
  final List<Certification>? certifications;
  final bool isLoading;

  const CertificationsSection({
    super.key,
    this.certifications,
    this.isLoading = false,
  });

  @override
  State<CertificationsSection> createState() => _CertificationsSectionState();
}

class _CertificationsSectionState extends State<CertificationsSection> {
  late final ScrollController _scrollController;
  Timer? _autoScrollTimer;
  bool _isPaused = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _startAutoScroll();
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  void _startAutoScroll() {
    _autoScrollTimer = Timer.periodic(const Duration(milliseconds: 50), (_) {
      if (_isPaused || !_scrollController.hasClients) return;

      final maxScroll = _scrollController.position.maxScrollExtent;
      final currentScroll = _scrollController.offset;

      if (currentScroll >= maxScroll) {
        _scrollController.jumpTo(0);
      } else {
        _scrollController.jumpTo(currentScroll + 0.5);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.surfaceMedium.withValues(alpha: 0.5),
      child: SectionWrapper(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(
              title: 'Awards & Certifications',
              subtitle: 'Trophy Case // Verified Achievements',
              accentColor: AppTheme.goldPrize,
            ),
            if (widget.isLoading)
              _buildLoadingState()
            else if (widget.certifications != null)
              _buildCarousel()
            else
              const SizedBox(height: 200),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return SizedBox(
      height: 220,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 3,
        separatorBuilder: (_, __) => const SizedBox(width: 24),
        itemBuilder: (_, __) => const ShimmerCard(height: 220, width: 280),
      ),
    );
  }

  Widget _buildCarousel() {
    // Sort to put grand prize first
    final sorted = List<Certification>.from(widget.certifications!);
    sorted.sort((a, b) {
      if (a.isGrandPrize && !b.isGrandPrize) return -1;
      if (!a.isGrandPrize && b.isGrandPrize) return 1;
      return b.year.compareTo(a.year);
    });

    return MouseRegion(
      onEnter: (_) => setState(() => _isPaused = true),
      onExit: (_) => setState(() => _isPaused = false),
      child: SizedBox(
        height: 240,
        child: ListView.separated(
          controller: _scrollController,
          scrollDirection: Axis.horizontal,
          itemCount: sorted.length * 2, // Duplicate for infinite scroll effect
          separatorBuilder: (_, __) => const SizedBox(width: 24),
          itemBuilder: (context, index) {
            final cert = sorted[index % sorted.length];
            return _buildCertCard(cert, index);
          },
        ),
      ),
    );
  }

  Widget _buildCertCard(Certification cert, int index) {
    final cardContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Icon/Badge placeholder
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: cert.isGrandPrize
                ? AppTheme.goldPrize.withValues(alpha: 0.2)
                : AppTheme.neonCyan.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: cert.isGrandPrize
                  ? AppTheme.goldPrize.withValues(alpha: 0.5)
                  : AppTheme.neonCyan.withValues(alpha: 0.5),
            ),
          ),
          child: Icon(
            cert.isGrandPrize ? Icons.emoji_events : Icons.verified,
            color: cert.isGrandPrize ? AppTheme.goldPrize : AppTheme.neonCyan,
            size: 30,
          ),
        ),
        const SizedBox(height: 16),
        // Year
        Text(
          cert.year.toString(),
          style: TextStyle(
            color: cert.isGrandPrize ? AppTheme.goldPrize : AppTheme.neonCyan,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            fontFamily: 'monospace',
          ),
        ),
        const SizedBox(height: 8),
        // Title
        Text(
          cert.name,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: cert.isGrandPrize
                ? AppTheme.goldPrize
                : AppTheme.textPrimary,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const Spacer(),
        // Issuer
        Text(
          cert.issuer,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: AppTheme.textSecondary),
        ),
      ],
    );

    final card = cert.isGrandPrize
        ? GrandPrizeCard(padding: const EdgeInsets.all(20), child: cardContent)
        : GlassmorphicCard(
            width: 280,
            height: 220,
            padding: const EdgeInsets.all(20),
            child: cardContent,
          );

    return SizedBox(
      width: 280,
      child: card
          .animate()
          .fadeIn(
            duration: 400.ms,
            delay: Duration(
              milliseconds: (index % widget.certifications!.length) * 100,
            ),
          )
          .slideY(begin: 0.1, curve: Curves.easeOutCubic),
    );
  }
}
