import 'dart:math';
import 'package:flutter/material.dart';

class DotsBackground extends StatefulWidget {
  final Widget? child;
  final Color? dotColor;
  final double dotSize;
  final double spacing;
  final bool animate;
  final Duration animationDuration;

  const DotsBackground({
    super.key,
    this.child,
    this.dotColor,
    this.dotSize = 2,
    this.spacing = 20,
    this.animate = false,
    this.animationDuration = const Duration(seconds: 3),
  });

  @override
  State<DotsBackground> createState() => _DotsBackgroundState();
}

class _DotsBackgroundState extends State<DotsBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    _animation = Tween<double>(
      begin: 0,
      end: 2 * pi,
    ).animate(_controller);

    if (widget.animate) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return CustomPaint(
              painter: _DotsPainter(
                dotColor: widget.dotColor ?? Colors.grey.withOpacity(0.3),
                dotSize: widget.dotSize,
                spacing: widget.spacing,
                animation: widget.animate ? _animation.value : 0,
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

class _DotsPainter extends CustomPainter {
  final Color dotColor;
  final double dotSize;
  final double spacing;
  final double animation;

  _DotsPainter({
    required this.dotColor,
    required this.dotSize,
    required this.spacing,
    required this.animation,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = dotColor
      ..style = PaintingStyle.fill;

    for (double x = 0; x <= size.width; x += spacing) {
      for (double y = 0; y <= size.height; y += spacing) {
        double opacity = 1.0;

        if (animation > 0) {
          final dx = x - size.width / 2;
          final dy = y - size.height / 2;
          final distance = sqrt(dx * dx + dy * dy);
          final maxDistance = sqrt(size.width * size.width + size.height * size.height) / 2;

          opacity = 0.3 + 0.7 * sin(animation - (distance / maxDistance) * pi).abs();
        }

        paint.color = dotColor.withOpacity(opacity * dotColor.opacity);

        canvas.drawCircle(
          Offset(x, y),
          dotSize,
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_DotsPainter oldDelegate) {
    return oldDelegate.animation != animation;
  }
}
