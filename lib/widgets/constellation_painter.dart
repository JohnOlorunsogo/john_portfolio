import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// A custom painter that draws connecting nodes (constellation effect)
/// representing Kubernetes clusters drifting behind the glass UI.
class ConstellationPainter extends CustomPainter {
  final double animationValue;
  final Offset? mousePosition;
  final List<ConstellationNode> nodes;
  final double parallaxFactor;

  ConstellationPainter({
    required this.animationValue,
    this.mousePosition,
    required this.nodes,
    this.parallaxFactor = 0.02,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final nodePaint = Paint()..style = PaintingStyle.fill;

    final linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5;

    // Apply parallax offset based on mouse position
    Offset parallaxOffset = Offset.zero;
    if (mousePosition != null) {
      final centerX = size.width / 2;
      final centerY = size.height / 2;
      parallaxOffset = Offset(
        (mousePosition!.dx - centerX) * parallaxFactor,
        (mousePosition!.dy - centerY) * parallaxFactor,
      );
    }

    // Draw connections between nearby nodes
    for (int i = 0; i < nodes.length; i++) {
      for (int j = i + 1; j < nodes.length; j++) {
        final node1 = nodes[i];
        final node2 = nodes[j];

        final pos1 =
            _getAnimatedPosition(node1, size, animationValue) +
            parallaxOffset * node1.depth;
        final pos2 =
            _getAnimatedPosition(node2, size, animationValue) +
            parallaxOffset * node2.depth;

        final distance = (pos1 - pos2).distance;
        final maxDistance = size.width * 0.15;

        if (distance < maxDistance) {
          final opacity =
              (1 - distance / maxDistance) * 0.3 * node1.depth * node2.depth;
          linePaint.color = AppTheme.neonCyan.withValues(alpha: opacity);
          canvas.drawLine(pos1, pos2, linePaint);
        }
      }
    }

    // Draw nodes
    for (final node in nodes) {
      final pos =
          _getAnimatedPosition(node, size, animationValue) +
          parallaxOffset * node.depth;

      // Only draw if within bounds
      if (pos.dx >= 0 &&
          pos.dx <= size.width &&
          pos.dy >= 0 &&
          pos.dy <= size.height) {
        final radius = node.radius * node.depth;

        // Outer glow
        nodePaint.color = node.color.withValues(alpha: 0.1 * node.depth);
        canvas.drawCircle(pos, radius * 3, nodePaint);

        // Core node
        nodePaint.color = node.color.withValues(alpha: 0.6 * node.depth);
        canvas.drawCircle(pos, radius, nodePaint);

        // Bright center
        nodePaint.color = node.color.withValues(alpha: 0.9 * node.depth);
        canvas.drawCircle(pos, radius * 0.5, nodePaint);
      }
    }
  }

  Offset _getAnimatedPosition(
    ConstellationNode node,
    Size size,
    double animation,
  ) {
    // Apply slow drift animation
    final driftX =
        math.sin(animation * node.speed + node.phase) * 20 * node.depth;
    final driftY =
        math.cos(animation * node.speed * 0.7 + node.phase) * 15 * node.depth;

    return Offset(node.x * size.width + driftX, node.y * size.height + driftY);
  }

  @override
  bool shouldRepaint(ConstellationPainter oldDelegate) {
    return animationValue != oldDelegate.animationValue ||
        mousePosition != oldDelegate.mousePosition;
  }
}

/// Node class for constellation points.
class ConstellationNode {
  final double x;
  final double y;
  final double radius;
  final double depth; // 0.0 to 1.0, affects size and opacity
  final double speed;
  final double phase;
  final Color color;

  const ConstellationNode({
    required this.x,
    required this.y,
    required this.radius,
    required this.depth,
    required this.speed,
    required this.phase,
    required this.color,
  });
}

/// Generates a list of random nodes for the constellation.
List<ConstellationNode> generateConstellationNodes({int count = 80}) {
  final random = math.Random(42); // Fixed seed for consistent layout
  final nodes = <ConstellationNode>[];

  for (int i = 0; i < count; i++) {
    final isCyan = random.nextBool();
    nodes.add(
      ConstellationNode(
        x: random.nextDouble(),
        y: random.nextDouble(),
        radius: 1.5 + random.nextDouble() * 2.5,
        depth: 0.3 + random.nextDouble() * 0.7,
        speed: 0.5 + random.nextDouble() * 1.5,
        phase: random.nextDouble() * math.pi * 2,
        color: isCyan ? AppTheme.neonCyan : AppTheme.serverGreen,
      ),
    );
  }

  return nodes;
}

/// Animated constellation background widget.
class ConstellationBackground extends StatefulWidget {
  final Widget child;
  final bool enableParallax;

  const ConstellationBackground({
    super.key,
    required this.child,
    this.enableParallax = true,
  });

  @override
  State<ConstellationBackground> createState() =>
      _ConstellationBackgroundState();
}

class _ConstellationBackgroundState extends State<ConstellationBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<ConstellationNode> _nodes;
  Offset? _mousePosition;

  @override
  void initState() {
    super.initState();
    _nodes = generateConstellationNodes();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 60),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onHover(PointerEvent event) {
    if (widget.enableParallax) {
      setState(() {
        _mousePosition = event.localPosition;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onHover: _onHover,
      child: Stack(
        children: [
          // Deep space gradient background
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.topLeft,
                radius: 1.5,
                colors: [
                  AppTheme.surfaceMedium,
                  AppTheme.deepSpaceBlue,
                  AppTheme.deeperSpace,
                ],
                stops: [0.0, 0.5, 1.0],
              ),
            ),
          ),
          // Constellation layer
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return CustomPaint(
                size: Size.infinite,
                painter: ConstellationPainter(
                  animationValue: _controller.value * math.pi * 2,
                  mousePosition: _mousePosition,
                  nodes: _nodes,
                ),
              );
            },
          ),
          // Subtle overlay gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  AppTheme.deepSpaceBlue.withValues(alpha: 0.5),
                ],
              ),
            ),
          ),
          // Content
          widget.child,
        ],
      ),
    );
  }
}
