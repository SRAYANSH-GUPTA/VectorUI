import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;

class LandingPage extends StatefulWidget {
  final VoidCallback onGetStarted;

  const LandingPage({super.key, required this.onGetStarted});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> with TickerProviderStateMixin {
  late List<FloatingCard> _cards;
  late AnimationController _floatController;
  late AnimationController _textController;
  int _currentTextIndex = 0;

  final List<String> _slogans = [
    'A beautiful library for',
    'Easy to use for',
    'Production ready for',
    'Copy and paste for',
    'Highly customizable for',
    'Seamless integration for',
    'Open source for',
    'Lightweight and fast for',
'Designed with care for',
'Crafted with Flutter in mind for',
'Developer-friendly for',
'Made with simplicity for',
'Optimized performance for',
'Powered by modern design for',
'Perfect building blocks for',
'Flexible components for',
'Smooth animations for',

'Built to scale for',
'Minimal setup for',
'Ready out-of-the-box for',
'Inspired by Material You for',
'Beautifully engineered for',
'Pixel-perfect widgets for',
'Code less, build more for',
'Future-proof UI for',
'Made to level-up your',

  ];

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 40),
    )..repeat();

    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    // Cycle through slogans
    _startTextAnimation();

    // Initialize floating cards
    _cards = List.generate(20, (index) => FloatingCard(index: index));
  }

  void _startTextAnimation() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        _textController.forward().then((_) {
          setState(() {
            _currentTextIndex = (_currentTextIndex + 1) % _slogans.length;
          });
          _textController.reverse().then((_) {
            _startTextAnimation();
          });
        });
      }
    });
  }

  @override
  void dispose() {
    _floatController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: Stack(
        children: [
          // Floating cards background
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _floatController,
              builder: (context, child) {
                return Stack(
                  clipBehavior: Clip.none,
                  children: _cards.map((card) {
                    return _buildFloatingCard(card);
                  }).toList(),
                );
              },
            ),
          ),
          // Main content - scrollable
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                _buildHeader(),
                SizedBox(
                  height: MediaQuery.of(context).size.height - 100,
                  child: _buildHeroSection(),
                ),
                // Additional content sections
                _buildFeaturesSection(),
                const SizedBox(height: 100),
                _buildFooterSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingCard(FloatingCard card) {
    final animation = _floatController.value;
    final offsetX = card.baseX + math.sin(animation * 2 * math.pi + card.phase) * 25;
    final offsetY = card.baseY + math.cos(animation * 2 * math.pi + card.phase) * 20;

    // Keep rotation minimal to prevent flipping/disappearing
    final rotationAmount = math.sin(animation * 2 * math.pi + card.phase) * 0.05;

    return Positioned(
      left: offsetX,
      top: offsetY,
      child: Transform(
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.001)
          ..rotateZ(card.rotationZ + rotationAmount),
        alignment: Alignment.center,
        child: Opacity(
          opacity: 0.6,
          child: Container(
            width: card.width,
            height: card.height,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: card.colors,
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: card.colors[0].withValues(alpha: 0.25),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo
          Row(
            children: [
              // Container(
              //   width: 32,
              //   height: 32,
              //   decoration: BoxDecoration(
              //     gradient: const LinearGradient(
              //       colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
              //     ),
              //     borderRadius: BorderRadius.circular(6),
              //   ),
              // ),
            ],
          ),
          // Navigation
          Row(
            children: [
              // _buildNavLink('Manifesto', () {}),
              // const SizedBox(width: 40),
              // _buildNavLink('Components', widget.onGetStarted),
              // const SizedBox(width: 40),
              _buildNavLink('Discover', widget.onGetStarted),
              const SizedBox(width: 44),
              // Auth buttons
              GestureDetector(
                onTap: () => {},
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
                  ),
                  child: Text(
                    'Github',
                    style: GoogleFonts.inter(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Pub.Dev',
                  style: GoogleFonts.inter(
                    color: const Color(0xFF0A0A0A),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNavLink(String text, VoidCallback onTap) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Text(
          text,
          style: GoogleFonts.inter(
            color: Colors.white.withValues(alpha: 0.7),
            fontSize: 15,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }

  Widget _buildHeroSection() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Main title
          Text(
            'VECTOR UI',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 120,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              height: 1.0,
              letterSpacing: -2,
            ),
          ),
          const SizedBox(height: 32),
          // Subtitle with animated text and bordered word
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedBuilder(
                animation: _textController,
                builder: (context, child) {
                  return FadeTransition(
                    opacity: Tween<double>(begin: 1.0, end: 0.0).animate(_textController),
                    child: Text(
                      _slogans[_currentTextIndex],
                      style: GoogleFonts.inter(
                        fontSize: 24,
                        color: Colors.white60,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(width: 12),
              MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: widget.onGetStarted,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.3), width: 1.5),
                    ),
                    child: Text(
                      'Flutter',
                      style: GoogleFonts.inter(
                        fontSize: 24,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 120),
          // Scroll indicator
          Column(
            children: [
              Text(
                'Scroll to explore',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: Colors.white.withValues(alpha: 0.4),
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
                ),
                child: Icon(
                  Icons.keyboard_arrow_down,
                  color: Colors.white.withValues(alpha: 0.5),
                  size: 20,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 100),
      child: Column(
        children: [
          Text(
            'Everything you need',
            style: GoogleFonts.inter(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Production-ready components built with Flutter',
            style: GoogleFonts.inter(
              fontSize: 18,
              color: Colors.white60,
            ),
          ),
          const SizedBox(height: 80),
          Wrap(
            spacing: 40,
            runSpacing: 40,
            alignment: WrapAlignment.center,
            children: [
              _buildFeatureCard(
                Icons.animation,
                'Smooth Animations',
                'All components feature smooth, performant animations',
              ),
              _buildFeatureCard(
                Icons.palette,
                'Highly Customizable',
                'Extensive customization options',
              ),
              _buildFeatureCard(
                Icons.code,
                'Copy & Paste',
                'Just copy and paste into your project',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(IconData icon, String title, String description) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: const Color(0xFF0F0F0F),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1A1A1A)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: Colors.white60,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 60),
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: Color(0xFF1A1A1A)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '© 2025 Vector UI',
            style: GoogleFonts.inter(
              color: Colors.white.withValues(alpha: 0.5),
              fontSize: 14,
            ),
          ),
          Row(
            children: [
              _buildFooterLink('Documentation'),
              const SizedBox(width: 32),
              _buildFooterLink('GitHub'),
              const SizedBox(width: 32),
              _buildFooterLink('Twitter'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFooterLink(String text) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onGetStarted,
        child: Text(
          text,
          style: GoogleFonts.inter(
            color: Colors.white.withValues(alpha: 0.6),
            fontSize: 14,
          ),
        ),
      ),
    );
  }

}

// Floating card data model
class FloatingCard {
  final double baseX;
  final double baseY;
  final double width;
  final double height;
  final double rotationX;
  final double rotationY;
  final double rotationZ;
  final double phase;
  final List<Color> colors;

  FloatingCard({required int index})
      : baseX = _calculateX(index),
        baseY = _calculateY(index),
        width = 100 + (index % 3) * 30,
        height = 140 + (index % 3) * 40,
        rotationX = (index * 0.2),
        rotationY = (index * 0.3),
        rotationZ = (index * 0.15),
        phase = (index * 0.6),
        colors = _getGradientColors(index);

  static double _calculateX(int index) {
    // Distribute cards across screen width (0 to 1600px)
    final positions = [
      50, 180, 320, 460, 600, 740, 880, 1020, 1160, 1300,
      100, 250, 390, 530, 670, 810, 950, 1090, 1230, 1370,
    ];
    return positions[index % positions.length].toDouble();
  }

  static double _calculateY(int index) {
    // Distribute cards across screen height (0 to 1000px)
    final positions = [
      60, 150, 240, 330, 420, 510, 600, 690, 780, 870,
      100, 190, 280, 370, 460, 550, 640, 730, 820, 910,
    ];
    return positions[index % positions.length].toDouble();
  }

  static List<Color> _getGradientColors(int index) {
    final gradients = [
      [const Color(0xFF6366F1), const Color(0xFF8B5CF6)],
      [const Color(0xFF8B5CF6), const Color(0xFFEC4899)],
      [const Color(0xFFEC4899), const Color(0xFFF59E0B)],
      [const Color(0xFF14B8A6), const Color(0xFF06B6D4)],
      [const Color(0xFF3B82F6), const Color(0xFF6366F1)],
      [const Color(0xFFF59E0B), const Color(0xFFEF4444)],
    ];
    return gradients[index % gradients.length];
  }
}

// Smooth scroll behavior for web
class SmoothScrollBehavior extends ScrollBehavior {
  const SmoothScrollBehavior();

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const BouncingScrollPhysics();
  }
}
