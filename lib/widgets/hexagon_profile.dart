import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Hexagonal clip path for the profile image.
class HexagonClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    final w = size.width;
    final h = size.height;

    // Create hexagon path
    path.moveTo(w * 0.5, 0);
    path.lineTo(w, h * 0.25);
    path.lineTo(w, h * 0.75);
    path.lineTo(w * 0.5, h);
    path.lineTo(0, h * 0.75);
    path.lineTo(0, h * 0.25);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

/// A hexagonal profile container with glowing border effect.
class HexagonProfile extends StatefulWidget {
  final String? imageUrl;
  final String? assetPath;
  final double size;
  final bool isLoading;

  const HexagonProfile({
    super.key,
    this.imageUrl,
    this.assetPath,
    this.size = 300,
    this.isLoading = false,
  });

  @override
  State<HexagonProfile> createState() => _HexagonProfileState();
}

class _HexagonProfileState extends State<HexagonProfile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _glowController;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _glowController,
      builder: (context, child) {
        final glowOpacity = 0.3 + (_glowController.value * 0.3);

        return Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: AppTheme.neonCyan.withValues(alpha: glowOpacity),
                blurRadius: 30,
                spreadRadius: 5,
              ),
              BoxShadow(
                color: AppTheme.serverGreen.withValues(
                  alpha: glowOpacity * 0.5,
                ),
                blurRadius: 40,
                spreadRadius: 10,
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Hexagon border
              CustomPaint(
                size: Size(widget.size, widget.size),
                painter: _HexagonBorderPainter(
                  glowProgress: _glowController.value,
                ),
              ),
              // Profile image
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ClipPath(
                  clipper: HexagonClipper(),
                  child: widget.isLoading
                      ? Container(
                          width: widget.size - 16,
                          height: widget.size - 16,
                          color: AppTheme.surfaceMedium,
                          child: const Center(
                            child: CircularProgressIndicator(
                              color: AppTheme.neonCyan,
                            ),
                          ),
                        )
                      : _buildImage(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildImage() {
    if (widget.assetPath != null && widget.assetPath!.isNotEmpty) {
      return Image.asset(
        widget.assetPath!,
        fit: BoxFit.cover,
        width: widget.size - 16,
        height: widget.size - 16,
        errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
      );
    }

    if (widget.imageUrl != null && widget.imageUrl!.isNotEmpty) {
      return Image.network(
        widget.imageUrl!,
        fit: BoxFit.cover,
        width: widget.size - 16,
        height: widget.size - 16,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return const Center(
            child: CircularProgressIndicator(color: AppTheme.neonCyan),
          );
        },
        errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
      );
    }

    return _buildPlaceholder();
  }

  Widget _buildPlaceholder() {
    return Center(
      child: Icon(
        Icons.person,
        size: widget.size * 0.4,
        color: AppTheme.neonCyan,
      ),
    );
  }
}

class _HexagonBorderPainter extends CustomPainter {
  final double glowProgress;

  _HexagonBorderPainter({required this.glowProgress});

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();
    final w = size.width;
    final h = size.height;

    // Create hexagon path
    path.moveTo(w * 0.5, 0);
    path.lineTo(w, h * 0.25);
    path.lineTo(w, h * 0.75);
    path.lineTo(w * 0.5, h);
    path.lineTo(0, h * 0.75);
    path.lineTo(0, h * 0.25);
    path.close();

    // Gradient border
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppTheme.neonCyan, AppTheme.serverGreen, AppTheme.neonCyan],
        stops: [0, glowProgress, 1],
      ).createShader(Offset.zero & size);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_HexagonBorderPainter oldDelegate) =>
      glowProgress != oldDelegate.glowProgress;
}
