import 'package:flutter/material.dart';

class GridPattern extends StatelessWidget {
  final Widget? child;
  final Color? gridColor;
  final double gridSize;
  final double strokeWidth;
  final bool showDots;

  const GridPattern({
    super.key,
    this.child,
    this.gridColor,
    this.gridSize = 20,
    this.strokeWidth = 1,
    this.showDots = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CustomPaint(
          painter: _GridPatternPainter(
            gridColor: gridColor ?? Colors.grey.withOpacity(0.2),
            gridSize: gridSize,
            strokeWidth: strokeWidth,
            showDots: showDots,
          ),
          child: Container(),
        ),
        if (child != null) child!,
      ],
    );
  }
}

class _GridPatternPainter extends CustomPainter {
  final Color gridColor;
  final double gridSize;
  final double strokeWidth;
  final bool showDots;

  _GridPatternPainter({
    required this.gridColor,
    required this.gridSize,
    required this.strokeWidth,
    required this.showDots,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = gridColor
      ..strokeWidth = strokeWidth
      ..style = showDots ? PaintingStyle.fill : PaintingStyle.stroke;

    if (showDots) {
      for (double x = 0; x <= size.width; x += gridSize) {
        for (double y = 0; y <= size.height; y += gridSize) {
          canvas.drawCircle(
            Offset(x, y),
            strokeWidth,
            paint,
          );
        }
      }
    } else {
      for (double x = 0; x <= size.width; x += gridSize) {
        canvas.drawLine(
          Offset(x, 0),
          Offset(x, size.height),
          paint,
        );
      }

      for (double y = 0; y <= size.height; y += gridSize) {
        canvas.drawLine(
          Offset(0, y),
          Offset(size.width, y),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_GridPatternPainter oldDelegate) => false;
}

class AnimatedGridPattern extends StatefulWidget {
  final Widget? child;
  final Color? gridColor;
  final double gridSize;
  final double strokeWidth;
  final Duration duration;

  const AnimatedGridPattern({
    super.key,
    this.child,
    this.gridColor,
    this.gridSize = 20,
    this.strokeWidth = 1,
    this.duration = const Duration(seconds: 3),
  });

  @override
  State<AnimatedGridPattern> createState() => _AnimatedGridPatternState();
}

class _AnimatedGridPatternState extends State<AnimatedGridPattern>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    )..repeat();

    _animation = Tween<double>(
      begin: 0,
      end: widget.gridSize,
    ).animate(_controller);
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
              painter: _AnimatedGridPainter(
                gridColor: widget.gridColor ?? Colors.grey.withOpacity(0.2),
                gridSize: widget.gridSize,
                strokeWidth: widget.strokeWidth,
                offset: _animation.value,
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

class _AnimatedGridPainter extends CustomPainter {
  final Color gridColor;
  final double gridSize;
  final double strokeWidth;
  final double offset;

  _AnimatedGridPainter({
    required this.gridColor,
    required this.gridSize,
    required this.strokeWidth,
    required this.offset,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = gridColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    for (double x = -gridSize + offset; x <= size.width; x += gridSize) {
      final opacity = 1 - (x % gridSize) / gridSize;
      paint.color = gridColor.withOpacity(opacity * gridColor.opacity);
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        paint,
      );
    }

    for (double y = -gridSize + offset; y <= size.height; y += gridSize) {
      final opacity = 1 - (y % gridSize) / gridSize;
      paint.color = gridColor.withOpacity(opacity * gridColor.opacity);
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_AnimatedGridPainter oldDelegate) {
    return oldDelegate.offset != offset;
  }
}
