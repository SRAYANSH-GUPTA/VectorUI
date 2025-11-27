import 'dart:math';
import 'package:flutter/material.dart';

class BeamEffect extends StatefulWidget {
  final Widget? child;
  final int beamCount;
  final Color? beamColor;
  final double speed;
  final double width;

  const BeamEffect({
    super.key,
    this.child,
    this.beamCount = 5,
    this.beamColor,
    this.speed = 1.0,
    this.width = 2,
  });

  @override
  State<BeamEffect> createState() => _BeamEffectState();
}

class _BeamEffectState extends State<BeamEffect>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Beam> _beams;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat();

    _beams = List.generate(
      widget.beamCount,
      (index) => Beam(
        x: _random.nextDouble(),
        progress: _random.nextDouble(),
        duration: 2 + _random.nextDouble() * 2,
        delay: _random.nextDouble() * 3,
      ),
    );

    _controller.addListener(_updateBeams);
  }

  void _updateBeams() {
    setState(() {
      for (var beam in _beams) {
        if (beam.delay > 0) {
          beam.delay -= 0.016;
        } else {
          beam.progress += (0.016 / beam.duration) * widget.speed;
          if (beam.progress >= 1) {
            beam.progress = 0;
            beam.x = _random.nextDouble();
            beam.delay = _random.nextDouble() * 2;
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
          painter: _BeamPainter(
            beams: _beams,
            beamColor: widget.beamColor ?? Colors.blue,
            width: widget.width,
          ),
          child: Container(),
        ),
        if (widget.child != null) widget.child!,
      ],
    );
  }
}

class Beam {
  double x;
  double progress;
  final double duration;
  double delay;

  Beam({
    required this.x,
    required this.progress,
    required this.duration,
    required this.delay,
  });
}

class _BeamPainter extends CustomPainter {
  final List<Beam> beams;
  final Color beamColor;
  final double width;

  _BeamPainter({
    required this.beams,
    required this.beamColor,
    required this.width,
  });

  @override
  void paint(Canvas canvas, Size size) {
    for (var beam in beams) {
      if (beam.delay > 0) continue;

      final x = beam.x * size.width;
      final startY = -size.height * 0.2 + beam.progress * size.height * 1.4;
      final endY = startY + size.height * 0.3;

      final paint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            beamColor.withOpacity(0),
            beamColor.withOpacity(0.8),
            beamColor.withOpacity(0),
          ],
          stops: const [0.0, 0.5, 1.0],
        ).createShader(Rect.fromLTWH(x, startY, width, endY - startY))
        ..strokeWidth = width;

      canvas.drawLine(
        Offset(x, startY),
        Offset(x, endY),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_BeamPainter oldDelegate) => true;
}
