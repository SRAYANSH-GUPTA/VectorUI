import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:async';
import 'dart:math';

class LoadingScreen extends StatefulWidget {
  final VoidCallback onLoadingComplete;

  const LoadingScreen({super.key, required this.onLoadingComplete});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen>
    with TickerProviderStateMixin {
  late AnimationController _coffeeController;
  late AnimationController _fadeController;
  late Animation<double> _coffeeAnimation;
  late Animation<double> _fadeAnimation;

  int _currentSloganIndex = 0;
  Timer? _sloganTimer;

  final List<String> _slogans = [
    'Brewing some cool things...',
    'Compiling awesome widgets...',
    'Initializing Flutter magic...',
    'Loading pixels & animations...',
    'Crafting beautiful UI...',
    'Spinning up the dev server...',
    'Warming up the components...',
    'Building something amazing...',
    'Fetching the good stuff...',
    'Making it pixel perfect...',
  ];

  @override
  void initState() {
    super.initState();

    _coffeeController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);

    _coffeeAnimation = Tween<double>(begin: 0, end: 10).animate(
      CurvedAnimation(parent: _coffeeController, curve: Curves.easeInOut),
    );

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeIn),
    );

    _fadeController.forward();

    // Change slogan every 2 seconds
    _sloganTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (mounted) {
        setState(() {
          _currentSloganIndex = (_currentSloganIndex + 1) % _slogans.length;
        });
      }
    });

    // Complete loading after minimum 3 seconds
    Future.delayed(const Duration(milliseconds: 3000), () {
      if (mounted) {
        _fadeController.reverse().then((_) {
          widget.onLoadingComplete();
        });
      }
    });
  }

  @override
  void dispose() {
    _coffeeController.dispose();
    _fadeController.dispose();
    _sloganTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Container(
        color: const Color(0xFF0A0A0A),
        child: Stack(
          children: [
            // Animated background particles
            ...List.generate(20, (index) {
              return _AnimatedParticle(
                key: ValueKey(index),
                delay: index * 0.2,
              );
            }),

            // Main content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Animated Coffee Icon
                  AnimatedBuilder(
                    animation: _coffeeAnimation,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(0, _coffeeAnimation.value),
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(
                              colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF6366F1).withOpacity(0.5),
                                blurRadius: 30,
                                spreadRadius: 10,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.coffee,
                            size: 60,
                            color: Colors.white,
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 48),

                  // Logo/Title
                  ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [
                        Color(0xFF6366F1),
                        Color(0xFF8B5CF6),
                        Color(0xFFEC4899),
                      ],
                    ).createShader(bounds),
                    child: Text(
                      'Flutter UI Bits',
                      style: GoogleFonts.inter(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Animated Slogan
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 500),
                    child: Text(
                      _slogans[_currentSloganIndex],
                      key: ValueKey(_currentSloganIndex),
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        color: Colors.white60,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),

                  const SizedBox(height: 48),

                  // Loading dots
                  const _LoadingDots(),
                ],
              ),
            ),

            // Bottom text
            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: Center(
                child: Text(
                  '70+ Animated Components',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LoadingDots extends StatefulWidget {
  const _LoadingDots();

  @override
  State<_LoadingDots> createState() => _LoadingDotsState();
}

class _LoadingDotsState extends State<_LoadingDots>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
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
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (index) {
            final delay = index * 0.3;
            final progress = (_controller.value - delay) % 1;
            final opacity = sin(progress * pi).clamp(0.3, 1.0);

            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF6366F1).withOpacity(opacity),
              ),
            );
          }),
        );
      },
    );
  }
}

class _AnimatedParticle extends StatefulWidget {
  final double delay;

  const _AnimatedParticle({super.key, required this.delay});

  @override
  State<_AnimatedParticle> createState() => _AnimatedParticleState();
}

class _AnimatedParticleState extends State<_AnimatedParticle>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  late double _startX;
  late double _startY;

  @override
  void initState() {
    super.initState();

    final random = Random();
    _startX = random.nextDouble();
    _startY = random.nextDouble();

    _controller = AnimationController(
      duration: Duration(milliseconds: 3000 + random.nextInt(2000)),
      vsync: this,
    );

    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);

    Future.delayed(Duration(milliseconds: (widget.delay * 1000).toInt()), () {
      if (mounted) {
        _controller.repeat();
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
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Positioned(
          left: MediaQuery.of(context).size.width * _startX,
          top: MediaQuery.of(context).size.height * (_startY - (_animation.value * 0.3)),
          child: Opacity(
            opacity: (1 - _animation.value) * 0.5,
            child: Container(
              width: 4,
              height: 4,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF6366F1),
              ),
            ),
          ),
        );
      },
    );
  }
}
