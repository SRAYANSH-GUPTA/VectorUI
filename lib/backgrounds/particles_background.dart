import 'dart:math';
import 'package:flutter/material.dart';

class ParticlesBackground extends StatefulWidget {
  final Widget? child;
  final int particleCount;
  final Color? particleColor;
  final double minParticleSize;
  final double maxParticleSize;
  final double speed;
  final bool connectParticles;
  final double connectionDistance;

  const ParticlesBackground({
    super.key,
    this.child,
    this.particleCount = 50,
    this.particleColor,
    this.minParticleSize = 2,
    this.maxParticleSize = 4,
    this.speed = 0.5,
    this.connectParticles = true,
    this.connectionDistance = 150,
  });

  @override
  State<ParticlesBackground> createState() => _ParticlesBackgroundState();
}

class _ParticlesBackgroundState extends State<ParticlesBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Particle> _particles;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat();

    _particles = List.generate(
      widget.particleCount,
      (index) => Particle(
        x: _random.nextDouble(),
        y: _random.nextDouble(),
        vx: (_random.nextDouble() - 0.5) * widget.speed,
        vy: (_random.nextDouble() - 0.5) * widget.speed,
        size: widget.minParticleSize +
            _random.nextDouble() *
                (widget.maxParticleSize - widget.minParticleSize),
      ),
    );

    _controller.addListener(_updateParticles);
  }

  void _updateParticles() {
    setState(() {
      for (var particle in _particles) {
        particle.x += particle.vx * 0.01;
        particle.y += particle.vy * 0.01;

        if (particle.x < 0 || particle.x > 1) particle.vx *= -1;
        if (particle.y < 0 || particle.y > 1) particle.vy *= -1;

        particle.x = particle.x.clamp(0.0, 1.0);
        particle.y = particle.y.clamp(0.0, 1.0);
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
          painter: _ParticlesPainter(
            particles: _particles,
            particleColor: widget.particleColor ?? Colors.white,
            connectParticles: widget.connectParticles,
            connectionDistance: widget.connectionDistance,
          ),
          child: Container(),
        ),
        if (widget.child != null) widget.child!,
      ],
    );
  }
}

class Particle {
  double x;
  double y;
  double vx;
  double vy;
  final double size;

  Particle({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.size,
  });
}

class _ParticlesPainter extends CustomPainter {
  final List<Particle> particles;
  final Color particleColor;
  final bool connectParticles;
  final double connectionDistance;

  _ParticlesPainter({
    required this.particles,
    required this.particleColor,
    required this.connectParticles,
    required this.connectionDistance,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = particleColor
      ..style = PaintingStyle.fill;

    if (connectParticles) {
      final linePaint = Paint()
        ..color = particleColor.withOpacity(0.2)
        ..strokeWidth = 1;

      for (int i = 0; i < particles.length; i++) {
        for (int j = i + 1; j < particles.length; j++) {
          final p1 = particles[i];
          final p2 = particles[j];

          final dx = (p1.x - p2.x) * size.width;
          final dy = (p1.y - p2.y) * size.height;
          final distance = sqrt(dx * dx + dy * dy);

          if (distance < connectionDistance) {
            final opacity = (1 - distance / connectionDistance) * 0.2;
            linePaint.color = particleColor.withOpacity(opacity);

            canvas.drawLine(
              Offset(p1.x * size.width, p1.y * size.height),
              Offset(p2.x * size.width, p2.y * size.height),
              linePaint,
            );
          }
        }
      }
    }

    for (var particle in particles) {
      canvas.drawCircle(
        Offset(particle.x * size.width, particle.y * size.height),
        particle.size,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_ParticlesPainter oldDelegate) => true;
}
