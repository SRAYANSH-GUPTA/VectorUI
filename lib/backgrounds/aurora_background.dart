import 'dart:math';
import 'package:flutter/material.dart';

class AuroraBackground extends StatefulWidget {
  final Widget? child;
  final List<Color>? colors;
  final Duration animationDuration;
  final double speed;

  const AuroraBackground({
    super.key,
    this.child,
    this.colors,
    this.animationDuration = const Duration(seconds: 10),
    this.speed = 1.0,
  });

  @override
  State<AuroraBackground> createState() => _AuroraBackgroundState();
}

class _AuroraBackgroundState extends State<AuroraBackground>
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
          const Color(0xFF667eea),
          const Color(0xFF764ba2),
          const Color(0xFFf093fb),
          const Color(0xFF4facfe),
        ];

    return Stack(
      children: [
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return CustomPaint(
              painter: _AuroraPainter(
                animation: _controller.value,
                colors: colors,
                speed: widget.speed,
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

class _AuroraPainter extends CustomPainter {
  final double animation;
  final List<Color> colors;
  final double speed;

  _AuroraPainter({
    required this.animation,
    required this.colors,
    required this.speed,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < colors.length; i++) {
      final color = colors[i];
      final angle = animation * 2 * pi * speed + (i * pi / 2);
      final dx = cos(angle) * size.width * 0.3;
      final dy = sin(angle) * size.height * 0.3;

      final center = Offset(
        size.width / 2 + dx,
        size.height / 2 + dy,
      );

      paint.shader = RadialGradient(
        colors: [
          color.withOpacity(0.6),
          color.withOpacity(0.3),
          color.withOpacity(0.0),
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromCircle(
        center: center,
        radius: size.longestSide * 0.6,
      ));

      canvas.drawCircle(center, size.longestSide * 0.6, paint);
    }
  }

  @override
  bool shouldRepaint(_AuroraPainter oldDelegate) {
    return oldDelegate.animation != animation;
  }
}
