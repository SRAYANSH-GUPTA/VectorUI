import 'dart:math';
import 'package:flutter/material.dart';

class StarsBackground extends StatefulWidget {
  final Widget? child;
  final int starCount;
  final Color? starColor;
  final double minStarSize;
  final double maxStarSize;
  final bool twinkle;

  const StarsBackground({
    super.key,
    this.child,
    this.starCount = 100,
    this.starColor,
    this.minStarSize = 1,
    this.maxStarSize = 3,
    this.twinkle = true,
  });

  @override
  State<StarsBackground> createState() => _StarsBackgroundState();
}

class _StarsBackgroundState extends State<StarsBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<StarData> _stars;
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
      (index) => StarData(
        x: _random.nextDouble(),
        y: _random.nextDouble(),
        size: widget.minStarSize +
            _random.nextDouble() * (widget.maxStarSize - widget.minStarSize),
        twinkleSpeed: 1 + _random.nextDouble() * 2,
        twinkleOffset: _random.nextDouble() * 2 * pi,
      ),
    );

    if (widget.twinkle) {
      _controller.addListener(() {
        setState(() {});
      });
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
        CustomPaint(
          painter: _StarsPainter(
            stars: _stars,
            starColor: widget.starColor ?? Colors.white,
            animationValue: widget.twinkle ? _controller.value : 0,
            twinkle: widget.twinkle,
          ),
          child: Container(),
        ),
        if (widget.child != null) widget.child!,
      ],
    );
  }
}

class StarData {
  final double x;
  final double y;
  final double size;
  final double twinkleSpeed;
  final double twinkleOffset;

  StarData({
    required this.x,
    required this.y,
    required this.size,
    required this.twinkleSpeed,
    required this.twinkleOffset,
  });
}

class _StarsPainter extends CustomPainter {
  final List<StarData> stars;
  final Color starColor;
  final double animationValue;
  final bool twinkle;

  _StarsPainter({
    required this.stars,
    required this.starColor,
    required this.animationValue,
    required this.twinkle,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = starColor
      ..style = PaintingStyle.fill;

    for (var star in stars) {
      final x = star.x * size.width;
      final y = star.y * size.height;

      double opacity = 1.0;
      if (twinkle) {
        opacity = 0.3 +
            0.7 *
                ((sin(animationValue * 2 * pi * star.twinkleSpeed +
                            star.twinkleOffset) +
                        1) /
                    2);
      }

      paint.color = starColor.withOpacity(opacity);

      canvas.drawCircle(
        Offset(x, y),
        star.size,
        paint,
      );

      if (opacity > 0.8) {
        paint.color = starColor.withOpacity(opacity * 0.3);
        canvas.drawCircle(
          Offset(x, y),
          star.size * 2,
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_StarsPainter oldDelegate) => twinkle;
}
