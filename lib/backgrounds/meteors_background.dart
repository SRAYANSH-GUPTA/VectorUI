import 'dart:math';
import 'package:flutter/material.dart';

class MeteorsBackground extends StatefulWidget {
  final Widget? child;
  final int meteorCount;
  final Color? meteorColor;
  final double speed;

  const MeteorsBackground({
    super.key,
    this.child,
    this.meteorCount = 20,
    this.meteorColor,
    this.speed = 1.0,
  });

  @override
  State<MeteorsBackground> createState() => _MeteorsBackgroundState();
}

class _MeteorsBackgroundState extends State<MeteorsBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Meteor> _meteors;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat();

    _initializeMeteors();
    _controller.addListener(_updateMeteors);
  }

  void _initializeMeteors() {
    _meteors = List.generate(
      widget.meteorCount,
      (index) => Meteor(
        x: _random.nextDouble(),
        y: _random.nextDouble() * 0.5,
        length: 50 + _random.nextDouble() * 100,
        speed: 0.5 + _random.nextDouble() * 1.0,
        delay: _random.nextDouble() * 5,
        angle: 45 + _random.nextDouble() * 30,
      ),
    );
  }

  void _updateMeteors() {
    setState(() {
      for (var meteor in _meteors) {
        if (meteor.delay > 0) {
          meteor.delay -= 0.016;
        } else {
          meteor.x += meteor.speed * 0.01 * widget.speed;
          meteor.y += meteor.speed * 0.01 * widget.speed;

          if (meteor.x > 1.5 || meteor.y > 1.5) {
            meteor.x = _random.nextDouble() * -0.5;
            meteor.y = _random.nextDouble() * 0.5;
            meteor.delay = _random.nextDouble() * 3;
          }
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
          painter: _MeteorsPainter(
            meteors: _meteors,
            meteorColor: widget.meteorColor ?? Colors.white,
          ),
          child: Container(),
        ),
        if (widget.child != null) widget.child!,
      ],
    );
  }
}

class Meteor {
  double x;
  double y;
  final double length;
  final double speed;
  double delay;
  final double angle;

  Meteor({
    required this.x,
    required this.y,
    required this.length,
    required this.speed,
    required this.delay,
    required this.angle,
  });
}

class _MeteorsPainter extends CustomPainter {
  final List<Meteor> meteors;
  final Color meteorColor;

  _MeteorsPainter({
    required this.meteors,
    required this.meteorColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    for (var meteor in meteors) {
      if (meteor.delay > 0) continue;

      final startX = meteor.x * size.width;
      final startY = meteor.y * size.height;

      final angleRad = meteor.angle * pi / 180;
      final endX = startX - cos(angleRad) * meteor.length;
      final endY = startY - sin(angleRad) * meteor.length;

      final paint = Paint()
        ..shader = LinearGradient(
          colors: [
            meteorColor.withOpacity(0),
            meteorColor.withOpacity(0.8),
            meteorColor,
          ],
          stops: const [0.0, 0.7, 1.0],
        ).createShader(Rect.fromPoints(
          Offset(endX, endY),
          Offset(startX, startY),
        ))
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round;

      canvas.drawLine(
        Offset(endX, endY),
        Offset(startX, startY),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_MeteorsPainter oldDelegate) => true;
}
