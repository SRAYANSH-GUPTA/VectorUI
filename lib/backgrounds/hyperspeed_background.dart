import 'dart:math';
import 'package:flutter/material.dart';

class HyperspeedBackground extends StatefulWidget {
  final Widget? child;
  final int starCount;
  final Color? starColor;
  final double speed;
  final double starSize;

  const HyperspeedBackground({
    super.key,
    this.child,
    this.starCount = 200,
    this.starColor,
    this.speed = 1.0,
    this.starSize = 2.0,
  });

  @override
  State<HyperspeedBackground> createState() => _HyperspeedBackgroundState();
}

class _HyperspeedBackgroundState extends State<HyperspeedBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Star> _stars;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat();

    _stars = List.generate(
      widget.starCount,
      (index) => Star(
        x: _random.nextDouble(),
        y: _random.nextDouble(),
        z: _random.nextDouble(),
        size: widget.starSize + _random.nextDouble() * widget.starSize,
      ),
    );

    _controller.addListener(_updateStars);
  }

  void _updateStars() {
    setState(() {
      for (var star in _stars) {
        star.z -= 0.01 * widget.speed;
        if (star.z <= 0) {
          star.z = 1;
          star.x = _random.nextDouble();
          star.y = _random.nextDouble();
        }
      }
    });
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
        CustomPaint(
          painter: _HyperspeedPainter(
            stars: _stars,
            starColor: widget.starColor ?? Colors.white,
          ),
          child: Container(),
        ),
        if (widget.child != null) widget.child!,
      ],
    );
  }
}

class Star {
  double x;
  double y;
  double z;
  final double size;

  Star({
    required this.x,
    required this.y,
    required this.z,
    required this.size,
  });
}

class _HyperspeedPainter extends CustomPainter {
  final List<Star> stars;
  final Color starColor;

  _HyperspeedPainter({
    required this.stars,
    required this.starColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = starColor
      ..style = PaintingStyle.fill;

    final centerX = size.width / 2;
    final centerY = size.height / 2;

    for (var star in stars) {
      final x = (star.x - 0.5) * size.width;
      final y = (star.y - 0.5) * size.height;

      final sx = centerX + (x / star.z);
      final sy = centerY + (y / star.z);

      final prevZ = star.z + 0.01;
      final px = centerX + (x / prevZ);
      final py = centerY + (y / prevZ);

      final opacity = (1 - star.z).clamp(0.0, 1.0);
      paint.color = starColor.withOpacity(opacity);

      final starSize = star.size / star.z;

      canvas.drawLine(
        Offset(px, py),
        Offset(sx, sy),
        paint..strokeWidth = starSize,
      );

      canvas.drawCircle(
        Offset(sx, sy),
        starSize,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_HyperspeedPainter oldDelegate) => true;
}
