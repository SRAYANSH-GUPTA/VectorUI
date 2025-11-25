import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_ui_bits/flutter_ui_bits.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter UI Bits - Documentation',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        textTheme: GoogleFonts.interTextTheme(),
      ),
      home: const DocumentationPage(),
    );
  }
}

class DocumentationPage extends StatefulWidget {
  const DocumentationPage({super.key});

  @override
  State<DocumentationPage> createState() => _DocumentationPageState();
}

class _DocumentationPageState extends State<DocumentationPage> {
  String _selectedComponent = 'AnimatedButton';

  final Map<String, List<String>> _categories = {
    'Buttons': ['AnimatedButton', 'ShimmerButton', 'GlowButton', 'RippleButton'],
    'Cards': ['BounceCard', 'FlipCard', 'GlassCard'],
    'Text Effects': ['BlurText', 'WaveText', 'GlitchText', 'TypewriterText'],
    'Backgrounds': ['AuroraBackground', 'ParticlesBackground', 'GradientMesh'],
    'Inputs': ['AnimatedTextField', 'FloatingLabelInput'],
    'Animations': ['BlobCursor', 'ParticleEffect', 'MagneticEffect'],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Container(
            width: 280,
            color: Colors.grey.shade50,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Colors.grey.shade200),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Flutter UI Bits',
                        style: GoogleFonts.inter(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Component Library',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: _categories.entries.map((category) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 12, top: 16, bottom: 8),
                            child: Text(
                              category.key,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey.shade600,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                          ...category.value.map((component) {
                            final isSelected = _selectedComponent == component;
                            return InkWell(
                              onTap: () => setState(() => _selectedComponent = component),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                margin: const EdgeInsets.only(bottom: 4),
                                decoration: BoxDecoration(
                                  color: isSelected ? Colors.blue.shade50 : Colors.transparent,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  component,
                                  style: TextStyle(
                                    color: isSelected ? Colors.blue.shade700 : Colors.grey.shade800,
                                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                                  ),
                                ),
                              ),
                            );
                          }),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ComponentDetailView(componentName: _selectedComponent),
          ),
        ],
      ),
    );
  }
}

class ComponentDetailView extends StatelessWidget {
  final String componentName;

  const ComponentDetailView({super.key, required this.componentName});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(40),
      children: [
        Text(
          componentName,
          style: GoogleFonts.inter(
            fontSize: 36,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          _getComponentDescription(componentName),
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey.shade700,
          ),
        ),
        const SizedBox(height: 40),
        Text(
          'Preview',
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(40),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Center(
            child: _buildComponentPreview(componentName),
          ),
        ),
        const SizedBox(height: 40),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Code',
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            ElevatedButton.icon(
              onPressed: () => _copyCode(context, componentName),
              icon: const Icon(Icons.copy, size: 16),
              label: const Text('Copy Code'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade600,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.grey.shade900,
            borderRadius: BorderRadius.circular(12),
          ),
          child: SelectableText(
            _getComponentCode(componentName),
            style: GoogleFonts.jetBrainsMono(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(height: 40),
        Text(
          'Installation',
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.blue.shade100),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Add to pubspec.yaml:',
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: SelectableText(
                  'dependencies:\n  flutter_ui_bits: ^0.0.1',
                  style: GoogleFonts.jetBrainsMono(fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildComponentPreview(String name) {
    switch (name) {
      case 'AnimatedButton':
        return AnimatedButton(
          text: 'Click Me',
          onPressed: () {},
          backgroundColor: Colors.blue,
        );
      case 'ShimmerButton':
        return ShimmerButton(
          text: 'Shimmer',
          onPressed: () {},
          backgroundColor: Colors.purple,
        );
      case 'GlowButton':
        return GlowButton(
          text: 'Glow',
          onPressed: () {},
          backgroundColor: Colors.pink,
        );
      case 'RippleButton':
        return RippleButton(
          text: 'Ripple',
          onPressed: () {},
          backgroundColor: Colors.teal,
        );
      case 'BounceCard':
        return BounceCard(
          onTap: () {},
          child: Container(
            width: 300,
            height: 200,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade400, Colors.blue.shade600],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Text(
                'Tap me!',
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        );
      case 'FlipCard':
        return FlipCard(
          width: 300,
          height: 200,
          front: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.purple.shade400, Colors.purple.shade600],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Text('Front', style: TextStyle(color: Colors.white, fontSize: 20)),
            ),
          ),
          back: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.pink.shade400, Colors.pink.shade600],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Text('Back', style: TextStyle(color: Colors.white, fontSize: 20)),
            ),
          ),
        );
      case 'GlassCard':
        return Container(
          width: 300,
          height: 200,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue.shade300, Colors.purple.shade300],
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(
            child: GlassCard(
              child: const Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'Glass Effect',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
          ),
        );
      case 'BlurText':
        return const BlurText(text: 'Blur Effect');
      case 'WaveText':
        return const WaveText(text: 'Wave');
      case 'GlitchText':
        return const GlitchText(text: 'Glitch');
      case 'TypewriterText':
        return const TypewriterText(
          text: 'Typing animation...',
          showCursor: true,
        );
      case 'AuroraBackground':
        return Container(
          width: 400,
          height: 200,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
          ),
          child: const AuroraBackground(
            child: Center(
              child: Text(
                'Aurora',
                style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        );
      case 'ParticlesBackground':
        return Container(
          width: 400,
          height: 200,
          decoration: BoxDecoration(
            color: Colors.black87,
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: const ParticlesBackground(
            particleCount: 30,
            particleColor: Colors.white,
            child: Center(
              child: Text(
                'Particles',
                style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        );
      case 'GradientMesh':
        return Container(
          width: 400,
          height: 200,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
          ),
          child: const GradientMesh(
            child: Center(
              child: Text(
                'Gradient Mesh',
                style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        );
      case 'AnimatedTextField':
        return const SizedBox(
          width: 300,
          child: AnimatedTextField(
            hintText: 'Enter text',
            labelText: 'Label',
          ),
        );
      case 'FloatingLabelInput':
        return const SizedBox(
          width: 300,
          child: FloatingLabelInput(
            label: 'Email',
          ),
        );
      case 'BlobCursor':
        return Container(
          width: 300,
          height: 200,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(16),
          ),
          child: BlobCursor(
            blobColor: Colors.blue,
            child: const Center(
              child: Text('Hover over me'),
            ),
          ),
        );
      case 'ParticleEffect':
        return Container(
          width: 300,
          height: 200,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(16),
          ),
          child: ParticleEffect(
            particleColor: Colors.blue,
            child: const Center(
              child: Text('Tap anywhere'),
            ),
          ),
        );
      case 'MagneticEffect':
        return MagneticEffect(
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Text(
                'Magnetic',
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        );
      default:
        return const Text('Component preview not available');
    }
  }

  String _getComponentDescription(String name) {
    final descriptions = {
      'AnimatedButton': 'A button with smooth scale and shadow animations on hover and press.',
      'ShimmerButton': 'A button featuring a shimmer effect that glides across continuously.',
      'GlowButton': 'A button with an animated pulsating glow effect around it.',
      'RippleButton': 'A button with custom ripple animation on tap.',
      'BounceCard': 'A card that bounces on tap with smooth spring animations.',
      'FlipCard': 'A card with flip animation to reveal content on the back.',
      'GlassCard': 'A card with glassmorphism design featuring blur effects.',
      'BlurText': 'Text that animates from blurred to clear focus.',
      'WaveText': 'Text with wave animation for each character.',
      'GlitchText': 'Text with glitch effect and color shifts.',
      'TypewriterText': 'Text with typewriter animation effect.',
      'AuroraBackground': 'Animated aurora borealis gradient background.',
      'ParticlesBackground': 'Animated particles with connections between them.',
      'GradientMesh': 'Animated gradient mesh background effect.',
      'AnimatedTextField': 'Text field with scale and glow animations on focus.',
      'FloatingLabelInput': 'Material-style input with floating label animation.',
      'BlobCursor': 'Morphing blob that follows the mouse cursor.',
      'ParticleEffect': 'Particle explosion effect triggered on tap.',
      'MagneticEffect': 'Magnetic attraction effect that responds to hover.',
    };
    return descriptions[name] ?? 'Component description';
  }

  String _getComponentCode(String name) {
    final codes = {
      'AnimatedButton': '''AnimatedButton(
  text: 'Click Me',
  onPressed: () {},
  backgroundColor: Colors.blue,
  scaleOnHover: 1.05,
)''',
      'ShimmerButton': '''ShimmerButton(
  text: 'Shimmer',
  onPressed: () {},
  backgroundColor: Colors.purple,
  shimmerColor: Colors.white,
)''',
      'GlowButton': '''GlowButton(
  text: 'Glow',
  onPressed: () {},
  backgroundColor: Colors.pink,
  maxGlowSpread: 15,
)''',
      'RippleButton': '''RippleButton(
  text: 'Ripple',
  onPressed: () {},
  backgroundColor: Colors.teal,
  rippleColor: Colors.white,
)''',
      'BounceCard': '''BounceCard(
  onTap: () {},
  bounceScale: 0.95,
  child: Container(
    width: 300,
    height: 200,
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [Colors.blue.shade400, Colors.blue.shade600],
      ),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Center(child: Text('Tap me!')),
  ),
)''',
      'FlipCard': '''FlipCard(
  width: 300,
  height: 200,
  front: Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [Colors.purple.shade400, Colors.purple.shade600],
      ),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Center(child: Text('Front')),
  ),
  back: Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [Colors.pink.shade400, Colors.pink.shade600],
      ),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Center(child: Text('Back')),
  ),
)''',
      'GlassCard': '''GlassCard(
  blurStrength: 10,
  backgroundColor: Colors.white.withOpacity(0.1),
  child: Padding(
    padding: EdgeInsets.all(20),
    child: Text('Glass Effect'),
  ),
)''',
      'BlurText': '''BlurText(
  text: 'Blur Effect',
  textStyle: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
  autoAnimate: true,
  maxBlur: 10,
)''',
      'WaveText': '''WaveText(
  text: 'Wave',
  textStyle: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
  waveHeight: 10,
  repeat: true,
)''',
      'GlitchText': '''GlitchText(
  text: 'Glitch',
  textStyle: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
  glitchColor1: Colors.red,
  glitchColor2: Colors.blue,
)''',
      'TypewriterText': '''TypewriterText(
  text: 'Typing animation...',
  textStyle: TextStyle(fontSize: 24),
  showCursor: true,
  repeat: true,
)''',
      'AuroraBackground': '''AuroraBackground(
  colors: [
    Color(0xFF667eea),
    Color(0xFF764ba2),
    Color(0xFFf093fb),
  ],
  child: Center(
    child: Text('Aurora'),
  ),
)''',
      'ParticlesBackground': '''ParticlesBackground(
  particleCount: 50,
  particleColor: Colors.white,
  connectParticles: true,
  child: Center(
    child: Text('Particles'),
  ),
)''',
      'GradientMesh': '''GradientMesh(
  colors: [
    Color(0xFF6366f1),
    Color(0xFF8b5cf6),
    Color(0xFFec4899),
  ],
  child: Center(
    child: Text('Gradient Mesh'),
  ),
)''',
      'AnimatedTextField': '''AnimatedTextField(
  hintText: 'Enter text',
  labelText: 'Label',
  prefixIcon: Icon(Icons.search),
  focusedBorderColor: Colors.blue,
)''',
      'FloatingLabelInput': '''FloatingLabelInput(
  label: 'Email',
  prefixIcon: Icon(Icons.email),
  focusedColor: Colors.blue,
)''',
      'BlobCursor': '''BlobCursor(
  blobColor: Colors.blue,
  blobSize: 40,
  child: YourWidget(),
)''',
      'ParticleEffect': '''ParticleEffect(
  particleCount: 20,
  particleColor: Colors.blue,
  emitOnTap: true,
  child: YourWidget(),
)''',
      'MagneticEffect': '''MagneticEffect(
  magneticStrength: 0.3,
  maxDistance: 100,
  child: YourWidget(),
)''',
    };
    return codes[name] ?? 'Code example not available';
  }

  void _copyCode(BuildContext context, String componentName) {
    Clipboard.setData(ClipboardData(text: _getComponentCode(componentName)));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Code copied to clipboard!'),
        backgroundColor: Colors.green.shade600,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
