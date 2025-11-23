import 'dart:math';
import 'package:flutter/material.dart';

class ParticleEffect extends StatefulWidget {
  final Widget child;
  final int particleCount;
  final Color? particleColor;
  final double maxParticleSize;
  final double minParticleSize;
  final Duration particleLifetime;
  final bool emitOnTap;

  const ParticleEffect({
    super.key,
    required this.child,
    this.particleCount = 20,
    this.particleColor,
    this.maxParticleSize = 8,
    this.minParticleSize = 2,
    this.particleLifetime = const Duration(milliseconds: 1000),
    this.emitOnTap = true,
  });

  @override
  State<ParticleEffect> createState() => _ParticleEffectState();
}

class _ParticleEffectState extends State<ParticleEffect>
    with TickerProviderStateMixin {
  final List<_Particle> _particles = [];
  final Random _random = Random();

  void _emitParticles(Offset position) {
    for (int i = 0; i < widget.particleCount; i++) {
      final controller = AnimationController(
        duration: widget.particleLifetime,
        vsync: this,
      );

      final angle = _random.nextDouble() * 2 * pi;
      final speed = 50 + _random.nextDouble() * 100;
      final size = widget.minParticleSize +
          _random.nextDouble() *
              (widget.maxParticleSize - widget.minParticleSize);

      final particle = _Particle(
        position: position,
        velocity: Offset(cos(angle) * speed, sin(angle) * speed),
        size: size,
        controller: controller,
        color: widget.particleColor ?? Colors.blue,
      );

      setState(() {
        _particles.add(particle);
      });

      controller.forward().then((_) {
        setState(() {
          _particles.remove(particle);
        });
        controller.dispose();
      });
    }
  }

  @override
  void dispose() {
    for (var particle in _particles) {
      particle.controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: widget.emitOnTap
          ? (details) => _emitParticles(details.localPosition)
          : null,
      child: Stack(
        children: [
          widget.child,
          ..._particles.map((particle) {
            return AnimatedBuilder(
              animation: particle.controller,
              builder: (context, child) {
                final progress = particle.controller.value;
                final dx = particle.position.dx +
                    particle.velocity.dx * progress;
                final dy = particle.position.dy +
                    particle.velocity.dy * progress +
                    (progress * progress * 100);

                return Positioned(
                  left: dx,
                  top: dy,
                  child: Opacity(
                    opacity: 1 - progress,
                    child: Container(
                      width: particle.size,
                      height: particle.size,
                      decoration: BoxDecoration(
                        color: particle.color,
                        shape: BoxShape.circle,
                      ),
                    ),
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

class _Particle {
  final Offset position;
  final Offset velocity;
  final double size;
  final AnimationController controller;
  final Color color;

  _Particle({
    required this.position,
    required this.velocity,
    required this.size,
    required this.controller,
    required this.color,
  });
}
