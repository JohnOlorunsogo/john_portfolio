import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/widgets.dart';

/// Hero Section - "The Command Deck"
/// Split view with text on left, interactive hexagonal profile on right.
class HeroSection extends StatelessWidget {
  final PersonalInfo? personalInfo;
  final bool isLoading;

  const HeroSection({super.key, this.personalInfo, this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return SectionWrapper(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 80,
        vertical: isMobile ? 60 : 120,
      ),
      child: isMobile
          ? _buildMobileLayout(context)
          : _buildDesktopLayout(context),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Left side - Text content
        Expanded(flex: 5, child: _buildTextContent(context)),
        const SizedBox(width: 60),
        // Right side - Hexagonal profile with orbiting electrons
        Expanded(flex: 4, child: _buildVisual(context)),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      children: [
        _buildVisual(context, size: 220),
        const SizedBox(height: 48),
        _buildTextContent(context, center: true),
      ],
    );
  }

  Widget _buildTextContent(BuildContext context, {bool center = false}) {
    if (isLoading) {
      return Column(
        crossAxisAlignment: center
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          const ShimmerText(width: 150),
          const SizedBox(height: 16),
          const ShimmerText(width: 350),
          const SizedBox(height: 8),
          const ShimmerText(width: 300),
          const SizedBox(height: 24),
          ShimmerLoading(height: 80, width: center ? 300 : double.infinity),
        ],
      );
    }

    final info = personalInfo!;

    return Column(
      crossAxisAlignment: center
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        // Status indicator
        Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: AppTheme.serverGreen.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppTheme.serverGreen.withValues(alpha: 0.5),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppTheme.serverGreen,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'AVAILABLE FOR OPPORTUNITIES',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppTheme.serverGreen,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            )
            .animate()
            .fadeIn(duration: 400.ms)
            .slideY(begin: -0.2, curve: Curves.easeOutCubic),

        const SizedBox(height: 24),

        // Name
        Text(
              info.name.toUpperCase(),
              textAlign: center ? TextAlign.center : TextAlign.left,
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                fontSize: MediaQuery.of(context).size.width < 768 ? 36 : 56,
              ),
            )
            .animate(delay: 100.ms)
            .fadeIn(duration: 500.ms)
            .slideX(begin: -0.1, curve: Curves.easeOutCubic),

        const SizedBox(height: 12),

        // Tagline with gradient
        ShaderMask(
              shaderCallback: (bounds) =>
                  AppTheme.primaryGradient.createShader(bounds),
              child: Text(
                info.tagline,
                textAlign: center ? TextAlign.center : TextAlign.left,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontSize: MediaQuery.of(context).size.width < 768 ? 20 : 28,
                ),
              ),
            )
            .animate(delay: 200.ms)
            .fadeIn(duration: 500.ms)
            .slideX(begin: -0.1, curve: Curves.easeOutCubic),

        const SizedBox(height: 24),

        // Summary
        Text(
          info.summary,
          textAlign: center ? TextAlign.center : TextAlign.left,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.8),
        ).animate(delay: 300.ms).fadeIn(duration: 500.ms),

        const SizedBox(height: 40),

        // Action buttons
        Wrap(
              spacing: 16,
              runSpacing: 16,
              alignment: center ? WrapAlignment.center : WrapAlignment.start,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _launchUrl(info.resumeUrl),
                  icon: const Icon(Icons.download),
                  label: const Text('DOWNLOAD CV'),
                ),
                OutlinedButton.icon(
                  onPressed: () => _launchUrl(info.githubLink),
                  icon: const Icon(Icons.code),
                  label: const Text('GITHUB'),
                ),
                OutlinedButton.icon(
                  onPressed: () => _launchUrl(info.linkedinLink),
                  icon: const Icon(Icons.business_center),
                  label: const Text('LINKEDIN'),
                ),
              ],
            )
            .animate(delay: 400.ms)
            .fadeIn(duration: 500.ms)
            .slideY(begin: 0.2, curve: Curves.easeOutCubic),
      ],
    );
  }

  Widget _buildVisual(BuildContext context, {double size = 280}) {
    return OrbitingElectronsWidget(
          orbitRadius: size * 0.65,
          center: HexagonProfile(
            assetPath: 'assets/images/photo.jpeg',
            size: size,
            isLoading: isLoading,
          ),
        )
        .animate()
        .fadeIn(duration: 800.ms)
        .scale(begin: const Offset(0.8, 0.8), curve: Curves.easeOutCubic);
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
