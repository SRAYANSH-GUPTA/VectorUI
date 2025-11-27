import 'package:flutter/material.dart';

class Spotlight extends StatefulWidget {
  final Widget child;
  final Color? spotlightColor;
  final double spotlightSize;
  final double blur;

  const Spotlight({
    super.key,
    required this.child,
    this.spotlightColor,
    this.spotlightSize = 300,
    this.blur = 100,
  });

  @override
  State<Spotlight> createState() => _SpotlightState();
}

class _SpotlightState extends State<Spotlight> {
  Offset _cursorPosition = Offset.zero;

  void _updateCursorPosition(PointerEvent details) {
    setState(() {
      _cursorPosition = details.localPosition;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onHover: _updateCursorPosition,
      child: Stack(
        children: [
          widget.child,
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(
                painter: _SpotlightPainter(
                  cursorPosition: _cursorPosition,
                  spotlightColor: widget.spotlightColor ?? Colors.white,
                  spotlightSize: widget.spotlightSize,
                  blur: widget.blur,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SpotlightPainter extends CustomPainter {
  final Offset cursorPosition;
  final Color spotlightColor;
  final double spotlightSize;
  final double blur;

  _SpotlightPainter({
    required this.cursorPosition,
    required this.spotlightColor,
    required this.spotlightSize,
    required this.blur,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [
          spotlightColor.withOpacity(0.3),
          spotlightColor.withOpacity(0.1),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromCircle(
        center: cursorPosition,
        radius: spotlightSize,
      ))
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, blur);

    canvas.drawCircle(cursorPosition, spotlightSize, paint);
  }

  @override
  bool shouldRepaint(_SpotlightPainter oldDelegate) {
    return oldDelegate.cursorPosition != cursorPosition;
  }
}
