import 'package:flutter/material.dart';

class RetroGrid extends StatefulWidget {
  final Widget? child;
  final Color? gridColor;
  final Color? glowColor;
  final double gridSize;
  final double lineWidth;
  final bool animate;
  final Duration animationDuration;

  const RetroGrid({
    super.key,
    this.child,
    this.gridColor,
    this.glowColor,
    this.gridSize = 50,
    this.lineWidth = 1,
    this.animate = true,
    this.animationDuration = const Duration(seconds: 3),
  });

  @override
  State<RetroGrid> createState() => _RetroGridState();
}

class _RetroGridState extends State<RetroGrid>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    _animation = Tween<double>(
      begin: 0,
      end: widget.gridSize,
    ).animate(_controller);

    if (widget.animate) {
      _controller.repeat();
    }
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
              painter: _RetroGridPainter(
                gridColor: widget.gridColor ?? const Color(0xFF00FFFF),
                glowColor: widget.glowColor ?? const Color(0xFFFF00FF),
                gridSize: widget.gridSize,
                lineWidth: widget.lineWidth,
                offset: widget.animate ? _animation.value : 0,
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

class _RetroGridPainter extends CustomPainter {
  final Color gridColor;
  final Color glowColor;
  final double gridSize;
  final double lineWidth;
  final double offset;

  _RetroGridPainter({
    required this.gridColor,
    required this.glowColor,
    required this.gridSize,
    required this.lineWidth,
    required this.offset,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = gridColor
      ..strokeWidth = lineWidth
      ..style = PaintingStyle.stroke;

    final glowPaint = Paint()
      ..color = glowColor.withOpacity(0.3)
      ..strokeWidth = lineWidth * 3
      ..style = PaintingStyle.stroke
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5);

    final perspectiveHeight = size.height * 0.7;

    for (double i = offset; i < size.width; i += gridSize) {
      final path = Path();
      path.moveTo(i, size.height);
      path.lineTo(
        size.width / 2 + (i - size.width / 2) * 0.3,
        perspectiveHeight,
      );
      canvas.drawPath(path, glowPaint);
      canvas.drawPath(path, paint);
    }

    for (double i = size.height; i >= perspectiveHeight; i -= gridSize) {
      final progress = (size.height - i) / (size.height - perspectiveHeight);
      final startX = size.width * (0.35 + progress * 0.15);
      final endX = size.width * (0.65 - progress * 0.15);

      canvas.drawLine(
        Offset(startX, i),
        Offset(endX, i),
        glowPaint,
      );
      canvas.drawLine(
        Offset(startX, i),
        Offset(endX, i),
        paint,
      );
    }

    final gradient = LinearGradient(
      begin: Alignment.bottomCenter,
      end: Alignment.topCenter,
      colors: [
        Colors.transparent,
        glowColor.withOpacity(0.1),
      ],
      stops: const [0.5, 1.0],
    );

    final gradientPaint = Paint()
      ..shader = gradient.createShader(
        Rect.fromLTWH(0, 0, size.width, size.height),
      );

    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      gradientPaint,
    );
  }

  @override
  bool shouldRepaint(_RetroGridPainter oldDelegate) {
    return oldDelegate.offset != offset;
  }
}
