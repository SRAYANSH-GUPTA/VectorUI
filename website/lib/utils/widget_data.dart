import 'package:flutter/material.dart';
import 'package:flutter_ui_bits/flutter_ui_bits.dart';

class WidgetData {
  static final Map<String, List<String>> categories = {
    'Buttons': [
      'AnimatedButton', 'ShimmerButton', 'GlowButton', 'RippleButton',
      'BounceButton', 'PulseButton', 'ShakeButton', 'FloatButton',
      'GradientButton', 'NeonButton',
    ],
    'Cards': ['BounceCard', 'FlipCard', 'GlassCard', 'ShiftingCards', 'LiquidGlassCard', 'ElectricCard', 'ScrollStack', 'ScrollStackTransition', 'MagicBentoCard', 'TiltedCard', 'LanyardCard', 'ProfileCard', 'PerspectiveScrollCard'],
    'Text Effects': [
      'BlurText', 'WaveText', 'GlitchText', 'TypewriterText',
      'FadeInText', 'ScrollText', 'GradientText', 'SplitColorText',
      'ScrambleText', 'LetterPullUp', 'RotateText', 'TextMorph',
      'CharByCharText', 'FlipText', 'SplitText', 'RevealText',
    ],
    'Backgrounds': [
      'AuroraBackground', 'ParticlesBackground', 'GradientMesh',
      'HyperspeedBackground', 'MeteorsBackground', 'RetroGrid',
      'StarsBackground', 'RippleGrid', 'WavesBackground', 'DotsBackground',
      'AnimatedGrid',
    ],
    'Layouts': ['BentoGrid', 'FlexDashboard', 'MasonryGrid', 'AnimatedAsciiFooter'],
    'Menus': ['BubbleMenu'],
    'Navigation': ['StaggeredDrawer', 'LiquidGlassNavBar'],
    'Carousels': ['CircularCarousel'],
    'Charts': ['AnimatedBarChart'],
    'Inputs': ['AnimatedTextField', 'FloatingLabelInput'],
    'Animations': ['BlobCursor', 'ParticleEffect', 'MagneticEffect', 'SplashCursor'],
    'Effects': ['Spotlight', 'BeamEffect', 'GridPattern', 'WaterRipple', 'GradualBlur'],
    'Loaders': ['SkeletonLoader', 'PulseLoader', 'SpinnerLoader', 'DotsLoader', 'CoffeeLoader'],
    'Badges': ['NotificationBadge', 'StatusBadge', 'AnimatedBadge'],
    'Tooltips': ['AnimatedTooltip'],
    'Avatars': ['GlowAvatar', 'RingAvatar'],
    'Progress': ['LinearProgress', 'CircularProgress'],
    'Chips': ['AnimatedChip'],
    'Switches': ['AnimatedToggle'],
  };

  static Widget buildPreview(String name) {
    switch (name) {
      // BUTTONS
      case 'AnimatedButton':
        return AnimatedButton(text: 'Click Me', onPressed: () {}, backgroundColor: const Color(0xFF6366F1));
      case 'ShimmerButton':
        return ShimmerButton(text: 'Shimmer Effect', onPressed: () {}, backgroundColor: const Color(0xFF8B5CF6));
      case 'GlowButton':
        return GlowButton(text: 'Glow Button', onPressed: () {}, backgroundColor: const Color(0xFFEC4899));
      case 'RippleButton':
        return RippleButton(text: 'Ripple', onPressed: () {}, backgroundColor: const Color(0xFF14B8A6));
      case 'BounceButton':
        return BounceButton(text: 'Bounce Me', onPressed: () {}, backgroundColor: const Color(0xFF8B5CF6));
      case 'PulseButton':
        return PulseButton(text: 'Pulse', onPressed: () {}, backgroundColor: const Color(0xFFEC4899));
      case 'ShakeButton':
        return ShakeButton(text: 'Shake', onPressed: () {}, backgroundColor: const Color(0xFFF59E0B));
      case 'FloatButton':
        return FloatButton(text: 'Float', onPressed: () {}, backgroundColor: const Color(0xFF14B8A6));
      case 'GradientButton':
        return GradientButton(
          text: 'Gradient',
          onPressed: () {},
          gradientColors: const [Color(0xFF6366F1), Color(0xFF8B5CF6), Color(0xFFEC4899)],
          textColor: Colors.white,
          animateGradient: true,
        );
      case 'NeonButton':
        return NeonButton(
          text: 'Neon',
          onPressed: () {},
          neonColor: const Color(0xFF00FFFF),
          textColor: Colors.white,
          animate: true,
        );

      // LOADERS
      case 'SkeletonLoader':
        return const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SkeletonLoader(width: 300, height: 20),
            SizedBox(height: 12),
            SkeletonLoader(width: 250, height: 20),
            SizedBox(height: 12),
            SkeletonLoader(width: 200, height: 20),
          ],
        );
      case 'PulseLoader':
        return const PulseLoader(color: Color(0xFF6366F1), dotSize: 14);
      case 'SpinnerLoader':
        return const SpinnerLoader(color: Color(0xFF8B5CF6), size: 48);
      case 'DotsLoader':
        return const DotsLoader(color: Color(0xFFEC4899), dotSize: 12);
      case 'CoffeeLoader':
        return const CoffeeLoader(
          text: 'Brewing some cool things...',
          coffeeColor: Color(0xFF8B4513),
          size: 100,
        );

      // BADGES
      case 'NotificationBadge':
        return const NotificationBadge(
          count: 12,
          badgeColor: Color(0xFFEF4444),
          child: Icon(Icons.notifications, size: 36, color: Colors.white70),
        );
      case 'StatusBadge':
        return const StatusBadge(
          status: BadgeStatus.online,
          size: 14,
          child: CircleAvatar(
            radius: 28,
            backgroundColor: Color(0xFF374151),
            child: Icon(Icons.person, color: Colors.white70),
          ),
        );
      case 'AnimatedBadge':
        return const AnimatedBadge(
          text: 'New Feature',
          icon: Icons.stars,
          backgroundColor: Color(0xFF6366F1),
          pulse: true,
        );

      // TOOLTIPS
      case 'AnimatedTooltip':
        return const AnimatedTooltip(
          message: 'This is a helpful tooltip!',
          backgroundColor: Color(0xFF1F2937),
          child: Icon(Icons.info_outline, size: 36, color: Colors.white70),
        );

      // AVATARS
      case 'GlowAvatar':
        return const GlowAvatar(
          initials: 'JD',
          size: 64,
          glowColor: Color(0xFF6366F1),
          backgroundColor: Color(0xFF374151),
          animate: true,
        );
      case 'RingAvatar':
        return const RingAvatar(
          initials: 'AB',
          size: 64,
          ringColor: Color(0xFF8B5CF6),
          ringWidth: 4,
          animate: true,
        );

      // PROGRESS
      case 'LinearProgress':
        return const SizedBox(
          width: 300,
          child: LinearProgress(
            value: 0.65,
            height: 10,
            progressColor: Color(0xFF6366F1),
            backgroundColor: Color(0xFF1F2937),
            showPercentage: true,
            animate: true,
          ),
        );
      case 'CircularProgress':
        return const CircularProgress(
          value: 0.75,
          size: 80,
          strokeWidth: 8,
          progressColor: Color(0xFF8B5CF6),
          backgroundColor: Color(0xFF1F2937),
          showPercentage: true,
        );

      // CHIPS
      case 'AnimatedChip':
        return const AnimatedChip(
          label: 'Flutter',
          icon: Icons.flutter_dash,
          backgroundColor: Color(0xFF6366F1),
          selected: true,
        );

      // SWITCHES
      case 'AnimatedToggle':
        return AnimatedToggle(
          value: true,
          onChanged: (v) {},
          activeColor: const Color(0xFF22C55E),
          width: 60,
          height: 32,
        );

      // TEXT EFFECTS
      case 'BlurText':
        return const BlurText(
          text: 'Blur Effect',
          textStyle: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
          autoAnimate: true,
        );
      case 'WaveText':
        return const WaveText(
          text: 'Wave Animation',
          textStyle: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
          repeat: true,
        );
      case 'GlitchText':
        return const GlitchText(
          text: 'GLITCH',
          textStyle: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white),
          glitchColor1: Color(0xFFFF0000),
          glitchColor2: Color(0xFF00FFFF),
        );
      case 'TypewriterText':
        return const TypewriterText(
          text: 'Hello, Vector UI!',
          textStyle: TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold),
          showCursor: true,
          repeat: true,
        );
      case 'FadeInText':
        return const FadeInText(
          text: 'Fade In',
          textStyle: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
        );
      case 'ScrollText':
        return const ScrollText(
          texts: ['Scroll Reveal', 'Amazing', 'Effect'],
        );
      case 'GradientText':
        return const GradientText(
          text: 'Gradient Text',
          gradient: LinearGradient(colors: [Color(0xFF6366F1), Color(0xFFEC4899)]),
        );
      case 'SplitColorText':
        return const SplitColorText(
          text: 'Split Color',
          textStyle: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        );
      case 'ScrambleText':
        return const ScrambleText(
          text: 'Scramble',
          textStyle: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
        );
      case 'LetterPullUp':
        return const LetterPullUp(
          text: 'Pull Up',
          textStyle: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
        );
      case 'RotateText':
        return const RotateText(
          texts: ['Rotate', 'Spin', 'Turn'],
        );
      case 'TextMorph':
        return const TextMorph(
          texts: ['Morph', 'Transform', 'Change'],
          textStyle: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
        );
      case 'CharByCharText':
        return const CharByCharText(
          text: 'Character',
          textStyle: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
        );
      case 'FlipText':
        return const FlipText(
          texts: ['Flip Text', 'Amazing', 'Effect'],
        );
      case 'SplitText':
        return const SplitText(
          text: 'Split Text',
          textStyle: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
        );
      case 'RevealText':
        return const RevealText(
          text: 'Reveal',
          textStyle: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
        );

      // CARDS
      case 'BounceCard':
        return BounceCard(
          onTap: () {},
          child: Container(
            width: 280,
            height: 180,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.touch_app, size: 40, color: Colors.white),
                  SizedBox(height: 8),
                  Text(
                    'Tap me!',
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );

      // INPUTS
      case 'AnimatedTextField':
        return const SizedBox(
          width: 300,
          child: AnimatedTextField(
            hintText: 'Enter your email',
            labelText: 'Email',
            prefixIcon: Icon(Icons.email),
            focusedBorderColor: Color(0xFF6366F1),
          ),
        );
      case 'FloatingLabelInput':
        return const SizedBox(
          width: 300,
          child: FloatingLabelInput(
            label: 'Username',
            prefixIcon: Icon(Icons.person),
            focusedColor: Color(0xFF8B5CF6),
          ),
        );

      // ANIMATIONS
      case 'BlobCursor':
        return Container(
          width: 320,
          height: 200,
          decoration: BoxDecoration(
            color: const Color(0xFF1F2937),
            borderRadius: BorderRadius.circular(16),
          ),
          child: BlobCursor(
            blobColor: const Color(0xFF6366F1),
            child: const Center(
              child: Text(
                'Hover over me',
                style: TextStyle(color: Colors.white70, fontSize: 18),
              ),
            ),
          ),
        );
      case 'ParticleEffect':
        return Container(
          width: 320,
          height: 200,
          decoration: BoxDecoration(
            color: const Color(0xFF1F2937),
            borderRadius: BorderRadius.circular(16),
          ),
          child: ParticleEffect(
            particleColor: const Color(0xFF8B5CF6),
            child: const Center(
              child: Text(
                'Tap anywhere',
                style: TextStyle(color: Colors.white70, fontSize: 18),
              ),
            ),
          ),
        );
      case 'MagneticEffect':
        return MagneticEffect(
          child: Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.adjust, size: 40, color: Colors.white),
                  SizedBox(height: 8),
                  Text(
                    'Magnetic',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );

      // EFFECTS
      case 'Spotlight':
        return Container(
          width: 400,
          height: 250,
          decoration: BoxDecoration(
            color: const Color(0xFF000000),
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: const Spotlight(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.lightbulb, size: 48, color: Colors.white),
                  SizedBox(height: 12),
                  Text(
                    'Spotlight Effect',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );
      case 'BeamEffect':
        return Container(
          width: 400,
          height: 250,
          decoration: BoxDecoration(
            color: const Color(0xFF0A0A0A),
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: const BeamEffect(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.flash_on, size: 48, color: Colors.white),
                  SizedBox(height: 12),
                  Text(
                    'Beam Effect',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );
      case 'GridPattern':
        return Container(
          width: 400,
          height: 250,
          decoration: BoxDecoration(
            color: const Color(0xFF0A0A0A),
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: const GridPattern(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.grid_on, size: 48, color: Colors.white),
                  SizedBox(height: 12),
                  Text(
                    'Grid Pattern',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );

      // BACKGROUNDS
      case 'AuroraBackground':
        return Container(
          width: 400,
          height: 250,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
          ),
          child: const AuroraBackground(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.auto_awesome, size: 48, color: Colors.white),
                  SizedBox(height: 12),
                  Text(
                    'Aurora Background',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );

      case 'ParticlesBackground':
        return Container(
          width: 400,
          height: 250,
          decoration: BoxDecoration(
            color: const Color(0xFF0F0F0F),
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: const ParticlesBackground(
            particleCount: 50,
            particleColor: Color(0xFF6366F1),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.bubble_chart, size: 48, color: Colors.white),
                  SizedBox(height: 12),
                  Text(
                    'Particles Background',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );

      case 'GradientMesh':
        return Container(
          width: 400,
          height: 250,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
          ),
          child: const GradientMesh(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.gradient, size: 48, color: Colors.white),
                  SizedBox(height: 12),
                  Text(
                    'Gradient Mesh',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );

      case 'HyperspeedBackground':
        return Container(
          width: 400,
          height: 250,
          decoration: BoxDecoration(
            color: const Color(0xFF000000),
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: const HyperspeedBackground(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.speed, size: 48, color: Colors.white),
                  SizedBox(height: 12),
                  Text(
                    'Hyperspeed',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );

      case 'MeteorsBackground':
        return Container(
          width: 400,
          height: 250,
          decoration: BoxDecoration(
            color: const Color(0xFF0A0A0A),
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: const MeteorsBackground(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.star, size: 48, color: Colors.white),
                  SizedBox(height: 12),
                  Text(
                    'Meteors',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );

      case 'RetroGrid':
        return Container(
          width: 400,
          height: 250,
          decoration: BoxDecoration(
            color: const Color(0xFF000000),
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: const RetroGrid(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.grid_4x4, size: 48, color: Colors.white),
                  SizedBox(height: 12),
                  Text(
                    'Retro Grid',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );

      case 'StarsBackground':
        return Container(
          width: 400,
          height: 250,
          decoration: BoxDecoration(
            color: const Color(0xFF000000),
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: const StarsBackground(
            starCount: 150,
            starColor: Colors.white,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.stars, size: 48, color: Colors.white),
                  SizedBox(height: 12),
                  Text(
                    'Stars',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );

      case 'RippleGrid':
        return Container(
          width: 400,
          height: 250,
          decoration: BoxDecoration(
            color: const Color(0xFF0A0A0A),
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: const RippleGrid(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.water, size: 48, color: Colors.white),
                  SizedBox(height: 12),
                  Text(
                    'Ripple Grid',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );

      case 'WavesBackground':
        return Container(
          width: 400,
          height: 250,
          decoration: BoxDecoration(
            color: const Color(0xFF0A0A0A),
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: const WavesBackground(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.waves, size: 48, color: Colors.white),
                  SizedBox(height: 12),
                  Text(
                    'Waves',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );

      case 'DotsBackground':
        return Container(
          width: 400,
          height: 250,
          decoration: BoxDecoration(
            color: const Color(0xFF0A0A0A),
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: const DotsBackground(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.blur_on, size: 48, color: Colors.white),
                  SizedBox(height: 12),
                  Text(
                    'Dots',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );

      case 'FlipCard':
        return FlipCard(
          width: 280,
          height: 180,
          front: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.front_hand, size: 40, color: Colors.white),
                  SizedBox(height: 8),
                  Text('Front', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          back: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFEC4899), Color(0xFFF59E0B)],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.back_hand, size: 40, color: Colors.white),
                  SizedBox(height: 8),
                  Text('Back', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
        );

      case 'GlassCard':
        return Container(
          width: 300,
          height: 200,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(
            child: GlassCard(
              child: Container(
                padding: const EdgeInsets.all(32),
                child: const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.wine_bar, size: 40, color: Colors.white),
                    SizedBox(height: 12),
                    Text(
                      'Glass Effect',
                      style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );

      case 'ShiftingCards':
        return ShiftingCards(
          cardWidth: 280,
          cardHeight: 180,
          autoShift: true,
          cards: [
            Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Center(child: Text('Card 1', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold))),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFFEC4899), Color(0xFFF59E0B)]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Center(child: Text('Card 2', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold))),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF14B8A6), Color(0xFF22C55E)]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Center(child: Text('Card 3', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold))),
            ),
          ],
        );

      case 'LiquidGlassCard':
        return const LiquidGlassCard(
          width: 320,
          height: 200,
          dandelionCount: 8,
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.auto_awesome, size: 48, color: Colors.white),
                SizedBox(height: 12),
                Text(
                  'Liquid Glass',
                  style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'With dandelions',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
        );

      // LAYOUTS
      case 'BentoGrid':
        return SizedBox(
          width: 500,
          child: BentoGrid(
            spacing: 12,
            items: [
              BentoGridItem(
                columnSpan: 2,
                rowSpan: 1,
                child: BentoCard(
                  backgroundColor: const Color(0xFF6366F1),
                  child: const Center(child: Text('2x1', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))),
                ),
              ),
              BentoGridItem(
                columnSpan: 1,
                rowSpan: 1,
                child: BentoCard(
                  backgroundColor: const Color(0xFF8B5CF6),
                  child: const Center(child: Text('1x1', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))),
                ),
              ),
              BentoGridItem(
                columnSpan: 1,
                rowSpan: 2,
                child: BentoCard(
                  backgroundColor: const Color(0xFFEC4899),
                  child: const Center(child: Text('1x2', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))),
                ),
              ),
              BentoGridItem(
                columnSpan: 2,
                rowSpan: 1,
                child: BentoCard(
                  backgroundColor: const Color(0xFF14B8A6),
                  child: const Center(child: Text('2x1', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))),
                ),
              ),
            ],
          ),
        );

      case 'FlexDashboard':
        return SizedBox(
          width: 500,
          child: FlexDashboard(
            crossAxisCount: 2,
            spacing: 16,
            items: [
              DashboardItem(
                child: DashboardCard(
                  backgroundColor: const Color(0xFF6366F1),
                  child: const Center(child: Text('Card 1', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))),
                ),
              ),
              DashboardItem(
                span: 2,
                child: DashboardCard(
                  backgroundColor: const Color(0xFF8B5CF6),
                  child: const Center(child: Text('Wide Card', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))),
                ),
              ),
              DashboardItem(
                child: DashboardCard(
                  backgroundColor: const Color(0xFFEC4899),
                  child: const Center(child: Text('Card 2', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))),
                ),
              ),
              DashboardItem(
                child: DashboardCard(
                  backgroundColor: const Color(0xFF14B8A6),
                  child: const Center(child: Text('Card 3', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))),
                ),
              ),
            ],
          ),
        );

      // CAROUSELS
      case 'CircularCarousel':
        return CircularCarousel(
          radius: 120,
          itemSize: 60,
          autoPlay: true,
          items: [
            Container(decoration: const BoxDecoration(color: Color(0xFF6366F1), borderRadius: BorderRadius.all(Radius.circular(12))), child: const Center(child: Text('1', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)))),
            Container(decoration: const BoxDecoration(color: Color(0xFF8B5CF6), borderRadius: BorderRadius.all(Radius.circular(12))), child: const Center(child: Text('2', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)))),
            Container(decoration: const BoxDecoration(color: Color(0xFFEC4899), borderRadius: BorderRadius.all(Radius.circular(12))), child: const Center(child: Text('3', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)))),
            Container(decoration: const BoxDecoration(color: Color(0xFFF59E0B), borderRadius: BorderRadius.all(Radius.circular(12))), child: const Center(child: Text('4', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)))),
            Container(decoration: const BoxDecoration(color: Color(0xFF14B8A6), borderRadius: BorderRadius.all(Radius.circular(12))), child: const Center(child: Text('5', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)))),
          ],
        );

      // CHARTS
      case 'AnimatedBarChart':
        return SizedBox(
          height: 300,
          child: AnimatedBarChart(
            bars: [
              BarData(height: 0.6, color: const Color(0xFF67E8F9)),
              BarData(height: 0.8, color: const Color(0xFFFBBF24)),
              BarData(height: 0.7, color: const Color(0xFF14B8A6)),
              BarData(height: 0.9, color: const Color(0xFF3B82F6)),
              BarData(height: 0.75, color: const Color(0xFFFB923C)),
              BarData(height: 0.65, color: const Color(0xFFA78BFA)),
            ],
          ),
        );

      // EFFECTS - Water Ripple
      case 'WaterRipple':
        return Container(
          width: 400,
          height: 250,
          decoration: BoxDecoration(
            color: const Color(0xFF0A0A0A),
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: const WaterRipple(
            continuous: true,
            rippleCount: 3,
            rippleColor: Color(0x406366F1),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.water_drop, size: 48, color: Colors.white),
                  SizedBox(height: 12),
                  Text(
                    'Water Ripple',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );

      // BACKGROUNDS - Animated Grid
      case 'AnimatedGrid':
        return Container(
          width: 400,
          height: 250,
          decoration: BoxDecoration(
            color: const Color(0xFF0A0A0A),
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: const AnimatedGridBackground(
            pattern: AnimationPattern.wave,
            gridSize: 40,
            gridColor: Color(0x306366F1),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.grid_4x4, size: 48, color: Colors.white),
                  SizedBox(height: 12),
                  Text(
                    'Animated Grid',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );

      // NEW CARDS
      case 'ElectricCard':
        return const ElectricCard(
          width: 300,
          height: 200,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.flash_on, size: 48, color: Colors.white),
                SizedBox(height: 12),
                Text('Electric Card', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        );

      case 'MagicBentoCard':
        return const MagicBentoCard(
          width: 250,
          height: 250,
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.auto_awesome, size: 48, color: Colors.white),
                SizedBox(height: 12),
                Text('Magic Bento', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
              ],
            ),
          ),
        );

      case 'TiltedCard':
        return const TiltedCard(
          width: 300,
          height: 200,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.threed_rotation, size: 48, color: Colors.white),
                SizedBox(height: 12),
                Text('Tilted Card', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('Hover to tilt', style: TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),
        );

      case 'ProfileCard':
        return ProfileCard(
          name: 'John Doe',
          title: 'Flutter Developer',
          bio: 'Passionate about creating beautiful UI experiences',
          socials: [
            ProfileSocial(icon: Icons.code, onTap: () {}),
            ProfileSocial(icon: Icons.brush, onTap: () {}),
          ],
        );

      case 'LanyardCard':
        return const LanyardCard(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('ID CARD', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              SizedBox(height: 16),
              Text('John Doe', style: TextStyle(fontSize: 18)),
              Text('Developer', style: TextStyle(fontSize: 14, color: Colors.grey)),
            ],
          ),
        );

      // ANIMATIONS & EFFECTS
      case 'SplashCursor':
        return Container(
          width: 400,
          height: 250,
          decoration: BoxDecoration(
            color: const Color(0xFF0A0A0A),
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: const SplashCursor(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.touch_app, size: 48, color: Colors.white),
                  SizedBox(height: 12),
                  Text('Splash Cursor', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('Tap anywhere', style: TextStyle(color: Colors.white70, fontSize: 14)),
                ],
              ),
            ),
          ),
        );

      case 'GradualBlur':
        return Container(
          width: 400,
          height: 250,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: const AnimatedGradualBlur(
            maxBlur: 15,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.blur_on, size: 48, color: Colors.white),
                  SizedBox(height: 12),
                  Text('Gradual Blur', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
        );

      // MENUS & NAVIGATION
      case 'BubbleMenu':
        return BubbleMenu(
          centerWidget: const Icon(Icons.menu, color: Colors.white),
          items: [
            BubbleMenuItem(icon: Icons.home, onTap: () {}),
            BubbleMenuItem(icon: Icons.search, onTap: () {}),
            BubbleMenuItem(icon: Icons.favorite, onTap: () {}),
            BubbleMenuItem(icon: Icons.settings, onTap: () {}),
          ],
        );

      case 'StaggeredDrawer':
        return Container(
          width: 280,
          height: 400,
          decoration: BoxDecoration(
            color: const Color(0xFF1F2937),
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: StaggeredDrawer(
            header: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Menu', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
              ],
            ),
            items: [
              DrawerItem(title: 'Home', icon: Icons.home, onTap: () {}),
              DrawerItem(title: 'Profile', icon: Icons.person, onTap: () {}),
              DrawerItem(title: 'Settings', icon: Icons.settings, onTap: () {}),
            ],
          ),
        );

      case 'LiquidGlassNavBar':
        return Container(
          width: 400,
          height: 200,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Stack(
            children: [
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: LiquidGlassNavBar(
                  currentIndex: 0,
                  onTap: (index) {},
                  items: const [
                    LiquidGlassNavBarItem(icon: Icons.home, label: 'Home'),
                    LiquidGlassNavBarItem(icon: Icons.search, label: 'Search'),
                    LiquidGlassNavBarItem(icon: Icons.favorite, label: 'Favorites'),
                    LiquidGlassNavBarItem(icon: Icons.person, label: 'Profile'),
                  ],
                ),
              ),
            ],
          ),
        );

      // LAYOUTS
      case 'MasonryGrid':
        return SizedBox(
          width: 500,
          height: 400,
          child: MasonryGrid(
            columns: 3,
            children: [
              MasonryCard(
                backgroundColor: const Color(0xFF6366F1),
                child: SizedBox(height: 120, child: const Center(child: Text('1', style: TextStyle(color: Colors.white, fontSize: 24)))),
              ),
              MasonryCard(
                backgroundColor: const Color(0xFF8B5CF6),
                child: SizedBox(height: 180, child: const Center(child: Text('2', style: TextStyle(color: Colors.white, fontSize: 24)))),
              ),
              MasonryCard(
                backgroundColor: const Color(0xFFEC4899),
                child: SizedBox(height: 150, child: const Center(child: Text('3', style: TextStyle(color: Colors.white, fontSize: 24)))),
              ),
            ],
          ),
        );

      case 'AnimatedAsciiFooter':
        return const AnimatedAsciiFooter(
          copyright: '© 2025 Vector UI. open source under GPL-3.0 license.',
          links: ['Privacy', 'Terms', 'Security'],
          asciiText: 'VECTOR UI',
        );

      case 'ScrollStack':
        return SizedBox(
          width: 350,
          height: 400,
          child: ScrollStack(
            children: [
              Container(color: const Color(0xFF6366F1), child: const Center(child: Text('Card 1', style: TextStyle(color: Colors.white, fontSize: 24)))),
              Container(color: const Color(0xFF8B5CF6), child: const Center(child: Text('Card 2', style: TextStyle(color: Colors.white, fontSize: 24)))),
              Container(color: const Color(0xFFEC4899), child: const Center(child: Text('Card 3', style: TextStyle(color: Colors.white, fontSize: 24)))),
            ],
          ),
        );

      case 'PerspectiveScrollCard':
        return SizedBox(
          width: 350,
          height: 500,
          child: ListView(
            children: [
              const SizedBox(height: 100),
              PerspectiveScrollCard(
                width: 300,
                height: 180,
                initialTilt: 0.5,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Center(
                    child: Text(
                      'Scroll Down',
                      style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 300),
              PerspectiveScrollCard(
                width: 300,
                height: 180,
                initialTilt: 0.5,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFEC4899), Color(0xFFF59E0B)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Center(
                    child: Text(
                      'Card 2',
                      style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 100),
            ],
          ),
        );

      case 'ScrollStackTransition':
        return Container(
          width: 400,
          height: 400,
          color: const Color(0xFF0A0A0A),
          child: ScrollStackTransition(
            cardWidth: 180,
            cardHeight: 240,
            scrollDistance: 150,
            cardSpacing: 15,
            cards: [
              Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF5B7C99), Color(0xFF456080)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.favorite, size: 40, color: Colors.white),
                      SizedBox(height: 12),
                      Text(
                        'Habit App',
                        style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF7A9B9E), Color(0xFF5A7B7E)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.trending_up, size: 40, color: Colors.white),
                      SizedBox(height: 12),
                      Text(
                        'Trade App',
                        style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFB85C50), Color(0xFF984C40)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.fitness_center, size: 40, color: Colors.white),
                      SizedBox(height: 12),
                      Text(
                        'Fitness App',
                        style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );

      default:
        return Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: const Color(0xFF1F2937),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.visibility, size: 48, color: Colors.white30),
              SizedBox(height: 16),
              Text(
                'Preview coming soon',
                style: TextStyle(color: Colors.white60, fontSize: 16),
              ),
            ],
          ),
        );
    }
  }

  static String getDescription(String name) {
    final descriptions = {
      // Buttons
      'AnimatedButton': 'A button with smooth scale and shadow animations on hover and press. Perfect for call-to-action buttons.',
      'ShimmerButton': 'A button featuring a shimmer effect that glides across continuously. Great for highlighting important actions.',
      'GlowButton': 'A button with an animated pulsating glow effect around it. Draws attention with its subtle glow animation.',
      'RippleButton': 'A button with custom ripple animation on tap. Material design inspired with customizable ripple effects.',
      'BounceButton': 'A button that bounces when tapped with spring animation. Fun and playful interaction feedback.',
      'PulseButton': 'A button with continuous pulse animation effect. Ideal for notifications or urgent actions.',
      'ShakeButton': 'A button that shakes when tapped. Great for error states or attention-grabbing interactions.',
      'FloatButton': 'A floating button with smooth hover animations. Perfect for floating action buttons.',
      'GradientButton': 'A button with animated gradient background. Modern and eye-catching design.',
      'NeonButton': 'A button with neon glow and border effects. Retro-futuristic aesthetic.',

      // Loaders
      'SkeletonLoader': 'Placeholder loading animation with shimmer effect. Shows content structure while loading.',
      'PulseLoader': 'Animated pulsing dots loader. Simple and elegant loading indicator.',
      'SpinnerLoader': 'Circular spinning loader indicator. Classic loading animation.',
      'DotsLoader': 'Bouncing dots loading animation. Playful loading state.',
      'CoffeeLoader': 'Animated coffee brewing loader with steam particles. Fun loading indicator with brewing message.',

      // Badges
      'NotificationBadge': 'Notification counter badge with scale animation. Perfect for notification counts.',
      'StatusBadge': 'Online/offline status indicator with pulse effect. Shows user availability status.',
      'AnimatedBadge': 'Customizable badge with hover and pulse animations. Versatile for various use cases.',

      // Tooltips
      'AnimatedTooltip': 'Tooltip with fade and scale entrance animations. Provides contextual information on hover.',

      // Avatars
      'GlowAvatar': 'Avatar with animated glow effect. Eye-catching user profile picture.',
      'RingAvatar': 'Avatar with animated rotating ring. Modern loading or active state indicator.',

      // Progress
      'LinearProgress': 'Linear progress bar with smooth animations. Track progress of tasks or uploads.',
      'CircularProgress': 'Circular progress indicator with percentage display. Compact progress visualization.',

      // Chips
      'AnimatedChip': 'Interactive chip with hover and selection animations. Great for tags and filters.',

      // Switches
      'AnimatedToggle': 'Toggle switch with smooth slide animation. Modern settings toggle.',

      // Text Effects
      'BlurText': 'Text that animates from blurred to clear focus. Reveals text with style.',
      'WaveText': 'Text with wave animation for each character. Dynamic text entrance.',
      'GlitchText': 'Text with glitch effect and color shifts. Digital distortion aesthetic.',
      'TypewriterText': 'Text with typewriter animation effect. Classic typing animation.',
      'FadeInText': 'Text with smooth fade in effect. Simple elegant entrance.',
      'ScrollText': 'Text with scroll reveal animation. Appears on scroll.',
      'GradientText': 'Text with gradient color effect. Colorful text styling.',
      'SplitColorText': 'Text with split color animation. Dual-tone text effect.',
      'ScrambleText': 'Character scramble effect. Matrix-style text animation.',
      'LetterPullUp': 'Letters pull up animation. Staggered entrance effect.',
      'RotateText': 'Rotating text effect. 3D rotation animation.',
      'TextMorph': 'Morphing text animation. Smooth text transitions.',
      'CharByCharText': 'Character by character reveal. Sequential text appearance.',
      'FlipText': 'Flipping text animation. Card flip effect.',
      'SplitText': 'Text split animation. Parts moving in.',
      'RevealText': 'Text reveal effect. Mask-based reveal.',

      // Backgrounds
      'AuroraBackground': 'Animated aurora borealis gradient. Beautiful flowing colors.',
      'ParticlesBackground': 'Animated particles with connections. Network visualization.',
      'GradientMesh': 'Animated gradient mesh effect. Modern fluid gradients.',
      'HyperspeedBackground': 'Hyperspeed lines animation. Space travel effect.',
      'MeteorsBackground': 'Falling meteors animation. Shooting stars effect.',
      'RetroGrid': 'Retro grid pattern animation. Synthwave aesthetic.',
      'StarsBackground': 'Starfield animation. Space background.',
      'RippleGrid': 'Rippling grid effect. Wave distortion.',
      'WavesBackground': 'Wave patterns animation. Flowing waves.',
      'DotsBackground': 'Animated dots pattern. Moving dot field.',
      'AnimatedGrid': 'Animated grid background with multiple patterns. Wave, pulse, diagonal, and radial effects.',

      // Cards
      'BounceCard': 'Card that bounces on tap. Interactive feedback.',
      'FlipCard': 'Card with flip animation to reveal back. Two-sided content.',
      'GlassCard': 'Glassmorphism design with blur. Modern frosted glass.',
      'ShiftingCards': 'Stacked cards that shift positions with smooth animations. Auto-play or tap to shift.',
      'LiquidGlassCard': 'Glassmorphism card with animated dandelion particles floating behind. Magical glass effect.',
      'ElectricCard': 'Card with animated electric bolts along the border. Lightning effect with customizable bolt count and color.',
      'MagicBentoCard': 'Bento card with spotlight effect following mouse cursor. Glassmorphism background with dynamic lighting.',
      'TiltedCard': '3D tilt effect card that responds to mouse movement. Includes glare effect and depth perception.',
      'ProfileCard': 'Expandable profile card with avatar, name, title, and bio. Includes social links and hero animation support.',
      'LanyardCard': 'Card with swinging lanyard animation. Natural pendulum motion with customizable swing angle.',
      'ScrollStack': 'Stacked cards that animate based on scroll position. Cards scale and translate as user scrolls.',
      'ScrollStackTransition': 'Cards that transition from 3D stacked fan layout to horizontal scrollable row. Animated transformation based on scroll progress.',
      'PerspectiveScrollCard': '3D perspective card that tilts backward and straightens on scroll. Tilted back at top, becomes straight as you scroll down.',

      // Inputs
      'AnimatedTextField': 'Text field with scale and glow on focus. Enhanced input field.',
      'FloatingLabelInput': 'Material-style floating label input. Classic material design.',

      // Animations
      'BlobCursor': 'Morphing blob that follows cursor. Interactive cursor effect.',
      'ParticleEffect': 'Particle explosion effect on tap. Burst animation.',
      'MagneticEffect': 'Magnetic attraction effect on hover. Elements follow cursor.',
      'SplashCursor': 'Particle explosion effect on tap with radial burst. Creates splash of particles with trails at cursor position.',

      // Effects
      'Spotlight': 'Spotlight effect following cursor. Stage lighting effect.',
      'BeamEffect': 'Beam animation effect. Light ray animation.',
      'GridPattern': 'Animated grid pattern. Background decoration.',
      'WaterRipple': 'Water ripple effect with expanding circles. Continuous or tap-activated ripples.',
      'GradualBlur': 'Gradual blur effect with linear gradient transition. Includes animated variant for dynamic blur effects.',

      // Layouts
      'BentoGrid': 'Flexible grid layout with customizable spans. Pinterest-style masonry layout.',
      'FlexDashboard': 'Responsive dashboard layout with hoverable cards. Modern dashboard design.',
      'MasonryGrid': 'Pinterest-style masonry grid layout. Automatically distributes items across columns for balanced layout.',
      'AnimatedAsciiFooter': 'Animated footer with ASCII art that forms from left-moving lines. Includes copyright, links, and customizable ASCII text branding.',

      // Carousels
      'CircularCarousel': '3D circular rotating carousel with depth effect. Auto-play and drag support.',

      // Charts
      'AnimatedBarChart': 'Animated bar chart with bars that rise from the bottom and split-color circles on top. Perfect for data visualization with smooth staggered animations.',

      // Menus
      'BubbleMenu': 'Radial bubble menu that expands in a circle. Menu items positioned using trigonometry with smooth animations.',

      // Navigation
      'StaggeredDrawer': 'Navigation drawer with staggered entrance animations. Items animate in sequence with customizable delay.',
      'LiquidGlassNavBar': 'Liquid glass bottom navigation bar inspired by Apple\'s native UI. Features glassmorphism with blur, smooth animations, and elegant transitions.',
    };
    return descriptions[name] ?? 'An animated Flutter widget component.';
  }

  static String getCode(String name) {
    final codes = {
      'AnimatedButton': '''AnimatedButton(
  text: 'Click Me',
  onPressed: () {
    // Handle tap
  },
  backgroundColor: Colors.blue,
  textColor: Colors.white,
  scaleOnHover: 1.05,
)''',
      'SkeletonLoader': '''SkeletonLoader(
  width: 300,
  height: 20,
  borderRadius: BorderRadius.circular(4),
  baseColor: Color(0xFFE0E0E0),
  highlightColor: Color(0xFFF5F5F5),
)''',
      'PulseLoader': '''PulseLoader(
  dotCount: 3,
  dotSize: 12,
  color: Colors.blue,
  duration: Duration(milliseconds: 1200),
)''',
      'SpinnerLoader': '''SpinnerLoader(
  size: 40,
  strokeWidth: 4,
  color: Colors.blue,
  duration: Duration(milliseconds: 1000),
)''',
      'DotsLoader': '''DotsLoader(
  dotCount: 3,
  dotSize: 10,
  color: Colors.blue,
  duration: Duration(milliseconds: 1400),
)''',
      'NotificationBadge': '''NotificationBadge(
  count: 5,
  badgeColor: Colors.red,
  textColor: Colors.white,
  size: 20,
  animate: true,
  child: Icon(Icons.notifications),
)''',
      'StatusBadge': '''StatusBadge(
  status: BadgeStatus.online,
  size: 12,
  showPulse: true,
  child: CircleAvatar(
    child: Icon(Icons.person),
  ),
)''',
      'AnimatedBadge': '''AnimatedBadge(
  text: 'New',
  icon: Icons.star,
  backgroundColor: Colors.blue,
  textColor: Colors.white,
  pulse: true,
  onTap: () {},
)''',
      'AnimatedTooltip': '''AnimatedTooltip(
  message: 'This is a tooltip',
  position: TooltipPosition.top,
  backgroundColor: Color(0xFF212121),
  textColor: Colors.white,
  child: Icon(Icons.info),
)''',
      'GlowAvatar': '''GlowAvatar(
  initials: 'AB',
  size: 60,
  glowColor: Colors.blue,
  backgroundColor: Colors.grey,
  animate: true,
  imageUrl: 'https://example.com/avatar.jpg',
)''',
      'RingAvatar': '''RingAvatar(
  initials: 'CD',
  size: 60,
  ringColor: Colors.purple,
  ringWidth: 3,
  animate: true,
)''',
      'LinearProgress': '''LinearProgress(
  value: 0.7,
  height: 8,
  backgroundColor: Color(0xFFE0E0E0),
  progressColor: Colors.blue,
  showPercentage: true,
  animate: true,
)''',
      'CircularProgress': '''CircularProgress(
  value: 0.75,
  size: 60,
  strokeWidth: 6,
  backgroundColor: Color(0xFFE0E0E0),
  progressColor: Colors.blue,
  showPercentage: true,
  animate: true,
)''',
      'AnimatedChip': '''AnimatedChip(
  label: 'Flutter',
  icon: Icons.code,
  backgroundColor: Colors.blue,
  textColor: Colors.white,
  selected: true,
  onTap: () {},
  onDelete: () {},
)''',
      'AnimatedToggle': '''AnimatedToggle(
  value: true,
  onChanged: (bool value) {
    // Handle change
  },
  activeColor: Colors.green,
  inactiveColor: Colors.grey,
  width: 50,
  height: 28,
)''',
      'TypewriterText': '''TypewriterText(
  text: 'Hello World',
  textStyle: TextStyle(fontSize: 24),
  showCursor: true,
  repeat: true,
  typingSpeed: Duration(milliseconds: 100),
)''',
      'BounceCard': '''BounceCard(
  onTap: () {},
  bounceScale: 0.95,
  child: Container(
    width: 300,
    height: 200,
    decoration: BoxDecoration(
      color: Colors.blue,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Center(child: Text('Tap me!')),
  ),
)''',
      'AnimatedTextField': '''AnimatedTextField(
  hintText: 'Enter text',
  labelText: 'Label',
  prefixIcon: Icon(Icons.search),
  focusedBorderColor: Colors.blue,
)''',
      'CoffeeLoader': '''CoffeeLoader(
  text: 'Brewing some cool things...',
  coffeeColor: Color(0xFF8B4513),
  textColor: Colors.black87,
  size: 80,
  duration: Duration(milliseconds: 2000),
)''',
      'ShiftingCards': '''ShiftingCards(
  cardWidth: 300,
  cardHeight: 200,
  autoShift: true,
  shiftDuration: Duration(milliseconds: 800),
  intervalDuration: Duration(seconds: 3),
  cards: [
    Container(color: Colors.blue),
    Container(color: Colors.purple),
    Container(color: Colors.pink),
  ],
)''',
      'LiquidGlassCard': '''LiquidGlassCard(
  width: 300,
  height: 200,
  borderRadius: 20,
  dandelionCount: 5,
  glassColor: Color(0x40FFFFFF),
  blur: 10,
  child: YourContent(),
)''',
      'BentoGrid': '''BentoGrid(
  spacing: 12,
  padding: EdgeInsets.all(16),
  items: [
    BentoGridItem(
      columnSpan: 2,
      rowSpan: 1,
      child: BentoCard(child: YourWidget()),
    ),
    BentoGridItem(
      columnSpan: 1,
      rowSpan: 2,
      child: BentoCard(child: YourWidget()),
    ),
  ],
)''',
      'FlexDashboard': '''FlexDashboard(
  crossAxisCount: 2,
  spacing: 16,
  items: [
    DashboardItem(
      child: DashboardCard(child: YourWidget()),
    ),
    DashboardItem(
      span: 2,
      child: DashboardCard(child: YourWidget()),
    ),
  ],
)''',
      'CircularCarousel': '''CircularCarousel(
  radius: 150,
  itemSize: 80,
  autoPlay: true,
  autoPlayDuration: Duration(seconds: 3),
  items: [
    Image.asset('item1.png'),
    Image.asset('item2.png'),
    Image.asset('item3.png'),
  ],
  onItemTap: (index) {
    print('Tapped item \$index');
  },
)''',
      'AnimatedBarChart': '''AnimatedBarChart(
  bars: [
    BarData(height: 0.6, color: Colors.cyan),
    BarData(height: 0.8, color: Colors.yellow),
    BarData(height: 0.7, color: Colors.teal),
    BarData(height: 0.9, color: Colors.blue),
    BarData(height: 0.75, color: Colors.orange),
  ],
  animationDuration: Duration(milliseconds: 1500),
  barWidth: 80,
  circleSize: 60,
  spacing: 8,
)

// With labels and values
AnimatedBarChartWithLabels(
  bars: [
    BarData(
      height: 0.6,
      color: Colors.cyan,
      label: 'Jan',
      value: '\$12.5K',
    ),
    BarData(
      height: 0.8,
      color: Colors.yellow,
      label: 'Feb',
      value: '\$16.2K',
    ),
  ],
)''',
      'AnimatedGrid': '''AnimatedGridBackground(
  pattern: AnimationPattern.wave,
  gridSize: 40,
  strokeWidth: 1,
  gridColor: Color(0x20000000),
  duration: Duration(seconds: 3),
  child: YourContent(),
)''',
      'WaterRipple': '''WaterRipple(
  continuous: true,
  rippleCount: 3,
  rippleColor: Color(0x40FFFFFF),
  maxRadius: 100,
  duration: Duration(milliseconds: 1500),
  child: YourContent(),
)''',
      'ElectricCard': '''ElectricCard(
  width: 300,
  height: 200,
  electricColor: Color(0xFF00FFFF),
  boltCount: 5,
  backgroundColor: Color(0xFF1F2937),
  child: Center(
    child: Text('Electric Card'),
  ),
)''',
      'MagicBentoCard': '''MagicBentoCard(
  width: 300,
  height: 200,
  spotlightColor: Color(0xFF6366F1),
  glassColor: Color(0x40FFFFFF),
  child: Padding(
    padding: EdgeInsets.all(24),
    child: Text('Magic Bento'),
  ),
)''',
      'TiltedCard': '''TiltedCard(
  width: 300,
  height: 200,
  maxTilt: 0.1,
  glareOpacity: 0.3,
  child: Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
      ),
    ),
    child: Center(child: Text('Tilt Me')),
  ),
)''',
      'ProfileCard': '''ProfileCard(
  name: 'John Doe',
  title: 'Flutter Developer',
  bio: 'Passionate about building beautiful UIs',
  imageUrl: 'https://example.com/avatar.jpg',
  socials: [
    ProfileSocial(
      icon: Icons.link,
      onTap: () {},
    ),
  ],
  backgroundColor: Color(0xFF1F2937),
  width: 320,
  height: 400,
)''',
      'LanyardCard': '''LanyardCard(
  width: 300,
  height: 400,
  swingAngle: 0.05,
  lanyardColor: Color(0xFF6366F1),
  child: Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
    ),
    child: YourContent(),
  ),
)''',
      'ScrollStack': '''ScrollStack(
  stackOffset: 20,
  scaleMultiplier: 0.05,
  children: [
    Container(
      height: 200,
      color: Colors.blue,
    ),
    Container(
      height: 200,
      color: Colors.purple,
    ),
    Container(
      height: 200,
      color: Colors.pink,
    ),
  ],
)''',
      'ScrollStackTransition': '''ScrollStackTransition(
  cardWidth: 280,
  cardHeight: 400,
  scrollDistance: 250,
  cardSpacing: 20,
  cards: [
    GenerativeCard(
      title: 'Make me habit app',
      subtitle: 'for people',
      headerColor: Color(0xFF5B7C99),
      content: YourContent(),
    ),
    GenerativeCard(
      title: 'Make me trade app',
      subtitle: 'for traders',
      headerColor: Color(0xFF7A9B9E),
      content: YourContent(),
    ),
    // Add more cards...
  ],
)''',
      'PerspectiveScrollCard': '''// Single card
PerspectiveScrollCard(
  width: 300,
  height: 200,
  initialTilt: 0.5,
  curve: Curves.easeOutCubic,
  child: Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
      ),
      borderRadius: BorderRadius.circular(16),
    ),
    child: YourContent(),
  ),
)

// Multiple cards in list
ListView(
  children: [
    PerspectiveScrollCard(
      child: YourCard1(),
    ),
    SizedBox(height: 20),
    PerspectiveScrollCard(
      child: YourCard2(),
    ),
  ],
)''',
      'SplashCursor': '''SplashCursor(
  particleCount: 20,
  particleColor: Color(0xFF6366F1),
  child: Container(
    width: 300,
    height: 300,
    color: Colors.black12,
    child: Center(
      child: Text('Tap anywhere'),
    ),
  ),
)''',
      'GradualBlur': '''// Static version
GradualBlur(
  startBlur: 0,
  endBlur: 10,
  direction: BlurDirection.topToBottom,
  child: YourContent(),
)

// Animated version
AnimatedGradualBlur(
  minBlur: 0,
  maxBlur: 10,
  direction: BlurDirection.leftToRight,
  duration: Duration(seconds: 2),
  child: YourContent(),
)''',
      'BubbleMenu': '''BubbleMenu(
  bubbleColor: Color(0xFF6366F1),
  bubbleSize: 60,
  centerWidget: Icon(
    Icons.add,
    color: Colors.white,
  ),
  items: [
    BubbleMenuItem(
      icon: Icons.home,
      onTap: () {},
    ),
    BubbleMenuItem(
      icon: Icons.search,
      onTap: () {},
    ),
    BubbleMenuItem(
      icon: Icons.settings,
      onTap: () {},
    ),
  ],
)''',
      'StaggeredDrawer': '''StaggeredDrawer(
  backgroundColor: Color(0xFF1F2937),
  width: 280,
  header: Column(
    children: [
      CircleAvatar(radius: 40),
      SizedBox(height: 12),
      Text('John Doe'),
    ],
  ),
  items: [
    DrawerItem(
      title: 'Home',
      subtitle: 'Dashboard',
      icon: Icons.home,
      iconColor: Color(0xFF6366F1),
      onTap: () {},
    ),
    DrawerItem(
      title: 'Profile',
      icon: Icons.person,
      onTap: () {},
    ),
  ],
)''',
      'MasonryGrid': '''MasonryGrid(
  columns: 3,
  spacing: 12,
  children: [
    MasonryCard(
      height: 150,
      color: Colors.blue,
      child: YourContent(),
    ),
    MasonryCard(
      height: 200,
      color: Colors.purple,
      child: YourContent(),
    ),
    MasonryCard(
      height: 180,
      color: Colors.pink,
      child: YourContent(),
    ),
  ],
)''',
      'AnimatedAsciiFooter': '''AnimatedAsciiFooter(
  copyright: '© 2025 Your Company. open source under GPL-3.0 license.',
  links: ['Privacy', 'Terms', 'Security'],
  asciiText: 'VECTOR UI',
  backgroundColor: Color(0xFF0A0A0A),
  textColor: Color(0xFF666666),
  animationDuration: Duration(milliseconds: 2000),
  onThemeToggle: () {
    // Handle theme toggle
  },
)

// Simple footer without animation
SimpleAsciiFooter(
  copyright: '© 2025 Your Company.',
  links: ['Privacy', 'Terms'],
)''',
      'LiquidGlassNavBar': '''LiquidGlassNavBar(
  currentIndex: _selectedIndex,
  onTap: (index) => setState(() => _selectedIndex = index),
  items: const [
    LiquidGlassNavBarItem(
      icon: Icons.home,
      label: 'Home',
    ),
    LiquidGlassNavBarItem(
      icon: Icons.search,
      label: 'Search',
    ),
    LiquidGlassNavBarItem(
      icon: Icons.favorite,
      label: 'Favorites',
    ),
    LiquidGlassNavBarItem(
      icon: Icons.person,
      label: 'Profile',
    ),
  ],
  selectedColor: Color(0xFF007AFF),
  backgroundColor: Color(0x40FFFFFF),
)

// Minimal variant
LiquidGlassNavBarMinimal(
  currentIndex: _selectedIndex,
  onTap: (index) => setState(() => _selectedIndex = index),
  icons: [Icons.home, Icons.search, Icons.favorite, Icons.person],
)''',
    };
    return codes[name] ?? '''// Code example coming soon
// Visit documentation for more details
$name(
  // Add your properties here
)''';
  }
}
