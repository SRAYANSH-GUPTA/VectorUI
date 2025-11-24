import 'package:flutter/material.dart';
import 'package:flutter_ui_bits/flutter_ui_bits.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter UI Bits Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      darkTheme: ThemeData.dark(useMaterial3: true),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Flutter UI Bits'),
          centerTitle: true,
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Buttons'),
              Tab(text: 'Cards'),
              Tab(text: 'Text Effects'),
              Tab(text: 'Backgrounds'),
              Tab(text: 'Inputs'),
              Tab(text: 'Animations'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ButtonsDemo(),
            CardsDemo(),
            TextEffectsDemo(),
            BackgroundsDemo(),
            InputsDemo(),
            AnimationsDemo(),
          ],
        ),
      ),
    );
  }
}

class ButtonsDemo extends StatelessWidget {
  const ButtonsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Buttons',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),

        const Text('Animated Button', style: TextStyle(fontSize: 18)),
        const SizedBox(height: 10),
        AnimatedButton(
          text: 'Click Me',
          onPressed: () {},
          backgroundColor: Colors.blue,
          icon: const Icon(Icons.touch_app, color: Colors.white),
        ),
        const SizedBox(height: 30),

        const Text('Shimmer Button', style: TextStyle(fontSize: 18)),
        const SizedBox(height: 10),
        ShimmerButton(
          text: 'Shimmer Effect',
          onPressed: () {},
          backgroundColor: Colors.purple,
          icon: const Icon(Icons.auto_awesome, color: Colors.white),
        ),
        const SizedBox(height: 30),

        const Text('Glow Button', style: TextStyle(fontSize: 18)),
        const SizedBox(height: 10),
        GlowButton(
          text: 'Glowing',
          onPressed: () {},
          backgroundColor: Colors.pink,
          icon: const Icon(Icons.wb_sunny, color: Colors.white),
        ),
        const SizedBox(height: 30),

        const Text('Ripple Button', style: TextStyle(fontSize: 18)),
        const SizedBox(height: 10),
        RippleButton(
          text: 'Tap for Ripple',
          onPressed: () {},
          backgroundColor: Colors.teal,
          icon: const Icon(Icons.water_drop, color: Colors.white),
        ),
      ],
    );
  }
}

class CardsDemo extends StatelessWidget {
  const CardsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Cards',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),

        const Text('Bounce Card', style: TextStyle(fontSize: 18)),
        const SizedBox(height: 10),
        BounceCard(
          onTap: () {},
          child: Container(
            height: 150,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade400, Colors.blue.shade600],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Text(
                'Tap me!',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 30),

        const Text('Flip Card', style: TextStyle(fontSize: 18)),
        const SizedBox(height: 10),
        FlipCard(
          width: double.infinity,
          height: 150,
          front: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.purple.shade400, Colors.purple.shade600],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Text(
                'Front',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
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
              child: Text(
                'Back',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 30),

        const Text('Glass Card', style: TextStyle(fontSize: 18)),
        const SizedBox(height: 10),
        Container(
          height: 200,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue.shade300, Colors.purple.shade300],
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(
            child: GlassCard(
              width: double.infinity,
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.blur_on, size: 40, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    'Glass Effect',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class TextEffectsDemo extends StatelessWidget {
  const TextEffectsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        Text(
          'Text Effects',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 30),

        Text('Blur Text', style: TextStyle(fontSize: 18)),
        SizedBox(height: 10),
        BlurText(
          text: 'Blur to Focus',
          textStyle: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 30),

        Text('Wave Text', style: TextStyle(fontSize: 18)),
        SizedBox(height: 10),
        WaveText(
          text: 'Wave Effect',
          textStyle: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 30),

        Text('Glitch Text', style: TextStyle(fontSize: 18)),
        SizedBox(height: 10),
        GlitchText(
          text: 'Glitch',
          textStyle: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 30),

        Text('Typewriter Text', style: TextStyle(fontSize: 18)),
        SizedBox(height: 10),
        TypewriterText(
          text: 'Typing animation...',
          textStyle: TextStyle(fontSize: 24),
          showCursor: true,
          repeat: true,
        ),
      ],
    );
  }
}

class BackgroundsDemo extends StatelessWidget {
  const BackgroundsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Backgrounds',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),

        const Text('Aurora Background', style: TextStyle(fontSize: 18)),
        const SizedBox(height: 10),
        Container(
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: const AuroraBackground(
              child: Center(
                child: Text(
                  'Aurora',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 30),

        const Text('Particles Background', style: TextStyle(fontSize: 18)),
        const SizedBox(height: 10),
        Container(
          height: 200,
          decoration: BoxDecoration(
            color: Colors.black87,
            borderRadius: BorderRadius.circular(16),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: const ParticlesBackground(
              particleCount: 30,
              particleColor: Colors.white,
              child: Center(
                child: Text(
                  'Particles',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 30),

        const Text('Gradient Mesh', style: TextStyle(fontSize: 18)),
        const SizedBox(height: 10),
        Container(
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: const GradientMesh(
              child: Center(
                child: Text(
                  'Gradient Mesh',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class InputsDemo extends StatelessWidget {
  const InputsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        Text(
          'Inputs',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 20),

        Text('Animated Text Field', style: TextStyle(fontSize: 18)),
        SizedBox(height: 10),
        AnimatedTextField(
          hintText: 'Enter your email',
          labelText: 'Email',
          prefixIcon: Icon(Icons.email),
        ),
        SizedBox(height: 30),

        Text('Floating Label Input', style: TextStyle(fontSize: 18)),
        SizedBox(height: 10),
        FloatingLabelInput(
          label: 'Password',
          obscureText: true,
          prefixIcon: Icon(Icons.lock),
        ),
        SizedBox(height: 30),

        FloatingLabelInput(
          label: 'Username',
          prefixIcon: Icon(Icons.person),
        ),
      ],
    );
  }
}

class AnimationsDemo extends StatelessWidget {
  const AnimationsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Animations',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),

        const Text('Blob Cursor', style: TextStyle(fontSize: 18)),
        const SizedBox(height: 10),
        Container(
          height: 200,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(16),
          ),
          child: BlobCursor(
            blobColor: Colors.blue,
            child: const Center(
              child: Text(
                'Hover over me',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
        ),
        const SizedBox(height: 30),

        const Text('Particle Effect', style: TextStyle(fontSize: 18)),
        const SizedBox(height: 10),
        Container(
          height: 200,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(16),
          ),
          child: ParticleEffect(
            particleColor: Colors.blue,
            child: const Center(
              child: Text(
                'Tap anywhere',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
        ),
        const SizedBox(height: 30),

        const Text('Magnetic Effect', style: TextStyle(fontSize: 18)),
        const SizedBox(height: 10),
        Center(
          child: MagneticEffect(
            magneticStrength: 0.3,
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
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
