import 'dart:math';
import 'package:flutter/material.dart';

class WavesBackground extends StatefulWidget {
  final Widget? child;
  final List<Color>? waveColors;
  final int waveCount;
  final double speed;
  final double amplitude;

  const WavesBackground({
    super.key,
    this.child,
    this.waveColors,
    this.waveCount = 3,
    this.speed = 1.0,
    this.amplitude = 50,
  });

  @override
  State<WavesBackground> createState() => _WavesBackgroundState();
}

class _WavesBackgroundState extends State<WavesBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: (3000 / widget.speed).round()),
      vsync: this,
    )..repeat();

    _animation = Tween<double>(
      begin: 0,
      end: 2 * pi,
    ).animate(_controller);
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
              painter: _WavesPainter(
                animation: _animation.value,
                waveColors: widget.waveColors ??
                    [
                      Colors.blue.withOpacity(0.3),
                      Colors.blue.withOpacity(0.2),
                      Colors.blue.withOpacity(0.1),
                    ],
                waveCount: widget.waveCount,
                amplitude: widget.amplitude,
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

class _WavesPainter extends CustomPainter {
  final double animation;
  final List<Color> waveColors;
  final int waveCount;
  final double amplitude;

  _WavesPainter({
    required this.animation,
    required this.waveColors,
    required this.waveCount,
    required this.amplitude,
  });

  @override
  void paint(Canvas canvas, Size size) {
    for (int i = 0; i < waveCount; i++) {
      final path = Path();
      final color = waveColors[i % waveColors.length];
      final offset = (i / waveCount) * 2 * pi;

      path.moveTo(0, size.height / 2);

      for (double x = 0; x <= size.width; x += 5) {
        final y = size.height / 2 +
            sin((x / size.width) * 2 * pi * 2 + animation + offset) * amplitude +
            (i * 20);

        path.lineTo(x, y);
      }

      path.lineTo(size.width, size.height);
      path.lineTo(0, size.height);
      path.close();

      final paint = Paint()
        ..color = color
        ..style = PaintingStyle.fill;

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(_WavesPainter oldDelegate) {
    return oldDelegate.animation != animation;
  }
}
