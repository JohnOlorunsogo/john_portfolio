import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// An electron widget that orbits around the hexagonal profile.
class OrbitingElectron extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final double size;

  const OrbitingElectron({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    this.size = 50,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withValues(alpha: 0.2),
            border: Border.all(color: color, width: 2),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.5),
                blurRadius: 15,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Icon(icon, color: color, size: size * 0.5),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

/// A widget that displays orbiting electrons around a center widget.
class OrbitingElectronsWidget extends StatefulWidget {
  final Widget center;
  final double orbitRadius;

  const OrbitingElectronsWidget({
    super.key,
    required this.center,
    this.orbitRadius = 180,
  });

  @override
  State<OrbitingElectronsWidget> createState() =>
      _OrbitingElectronsWidgetState();
}

class _OrbitingElectronsWidgetState extends State<OrbitingElectronsWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  // Electron definitions
  static const _electrons = [
    _ElectronData(
      icon: Icons.flutter_dash,
      label: 'Flutter',
      color: AppTheme.serverGreen,
      startAngle: 0,
      speed: 1.0,
    ),
    _ElectronData(
      icon: Icons.cloud,
      label: 'Cloud',
      color: AppTheme.neonCyan,
      startAngle: 2.094, // 120 degrees
      speed: 0.8,
    ),
    _ElectronData(
      icon: Icons.settings,
      label: 'DevOps',
      color: AppTheme.warningOrange,
      startAngle: 4.189, // 240 degrees
      speed: 1.2,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.orbitRadius * 2 + 100,
      height: widget.orbitRadius * 2 + 100,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Orbit paths
          Container(
            width: widget.orbitRadius * 2,
            height: widget.orbitRadius * 2,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppTheme.cardBorder.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
          ),
          // Center widget
          widget.center,
          // Orbiting electrons
          ...List.generate(_electrons.length, (index) {
            final electron = _electrons[index];
            return AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                final angle =
                    electron.startAngle +
                    (_controller.value * 2 * math.pi * electron.speed);
                final x = math.cos(angle) * widget.orbitRadius;
                final y = math.sin(angle) * widget.orbitRadius;
                return Transform.translate(
                  offset: Offset(x, y),
                  child: OrbitingElectron(
                    icon: electron.icon,
                    label: electron.label,
                    color: electron.color,
                  ),
                );
              },
            );
          }),
        ],
      ),
    );
  }
}

class _ElectronData {
  final IconData icon;
  final String label;
  final Color color;
  final double startAngle;
  final double speed;

  const _ElectronData({
    required this.icon,
    required this.label,
    required this.color,
    required this.startAngle,
    required this.speed,
  });
}
