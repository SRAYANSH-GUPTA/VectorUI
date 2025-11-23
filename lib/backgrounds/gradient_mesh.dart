import 'dart:math';
import 'package:flutter/material.dart';

class GradientMesh extends StatefulWidget {
  final Widget? child;
  final List<Color>? colors;
  final Duration animationDuration;
  final int meshPoints;
  final double intensity;

  const GradientMesh({
    super.key,
    this.child,
    this.colors,
    this.animationDuration = const Duration(seconds: 8),
    this.meshPoints = 5,
    this.intensity = 0.3,
  });

  @override
  State<GradientMesh> createState() => _GradientMeshState();
}

class _GradientMeshState extends State<GradientMesh>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = widget.colors ??
        [
          const Color(0xFF6366f1),
          const Color(0xFF8b5cf6),
          const Color(0xFFec4899),
          const Color(0xFF06b6d4),
        ];

    return Stack(
      children: [
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return CustomPaint(
              painter: _GradientMeshPainter(
                animation: _controller.value,
                colors: colors,
                meshPoints: widget.meshPoints,
                intensity: widget.intensity,
              ),
              child: Container(),
            );
          },
        ),
        if (widget.child != null) widget.child!,
      ],
    );
  }
}

class _GradientMeshPainter extends CustomPainter {
  final double animation;
  final List<Color> colors;
  final int meshPoints;
  final double intensity;

  _GradientMeshPainter({
    required this.animation,
    required this.colors,
    required this.meshPoints,
    required this.intensity,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < meshPoints; i++) {
      for (int j = 0; j < meshPoints; j++) {
        final colorIndex = (i + j) % colors.length;
        final color = colors[colorIndex];

        final baseX = (i / (meshPoints - 1)) * size.width;
        final baseY = (j / (meshPoints - 1)) * size.height;

        final angle = animation * 2 * pi + (i + j) * 0.5;
        final offsetX = cos(angle) * size.width * intensity;
        final offsetY = sin(angle) * size.height * intensity;

        final center = Offset(baseX + offsetX, baseY + offsetY);

        paint.shader = RadialGradient(
          colors: [
            color.withOpacity(0.4),
            color.withOpacity(0.2),
            color.withOpacity(0.0),
          ],
          stops: const [0.0, 0.5, 1.0],
        ).createShader(Rect.fromCircle(
          center: center,
          radius: size.longestSide * 0.5,
        ));

        canvas.drawCircle(center, size.longestSide * 0.5, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_GradientMeshPainter oldDelegate) {
    return oldDelegate.animation != animation;
  }
}
