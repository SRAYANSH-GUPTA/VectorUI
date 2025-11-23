import 'dart:math';
import 'package:flutter/material.dart';

class BlobCursor extends StatefulWidget {
  final Widget child;
  final Color? blobColor;
  final double blobSize;
  final Duration animationDuration;
  final bool showBlob;

  const BlobCursor({
    super.key,
    required this.child,
    this.blobColor,
    this.blobSize = 40,
    this.animationDuration = const Duration(milliseconds: 100),
    this.showBlob = true,
  });

  @override
  State<BlobCursor> createState() => _BlobCursorState();
}

class _BlobCursorState extends State<BlobCursor>
    with TickerProviderStateMixin {
  Offset _cursorPosition = Offset.zero;
  late AnimationController _morphController;
  bool _isHovering = false;

  @override
  void initState() {
    super.initState();
    _morphController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _morphController.dispose();
    super.dispose();
  }

  void _updateCursorPosition(PointerEvent details) {
    setState(() {
      _cursorPosition = details.localPosition;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      onHover: _updateCursorPosition,
      child: Stack(
        children: [
          widget.child,
          if (widget.showBlob && _isHovering)
            Positioned(
              left: _cursorPosition.dx - widget.blobSize / 2,
              top: _cursorPosition.dy - widget.blobSize / 2,
              child: IgnorePointer(
                child: AnimatedBuilder(
                  animation: _morphController,
                  builder: (context, child) {
                    return CustomPaint(
                      size: Size(widget.blobSize, widget.blobSize),
                      painter: _BlobPainter(
                        color: widget.blobColor ??
                            Theme.of(context).primaryColor,
                        animation: _morphController.value,
                      ),
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _BlobPainter extends CustomPainter {
  final Color color;
  final double animation;

  _BlobPainter({
    required this.color,
    required this.animation,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withOpacity(0.5)
      ..style = PaintingStyle.fill;

    final path = Path();
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    for (double i = 0; i < 360; i += 30) {
      final angle = i * pi / 180;
      final morphOffset =
          sin(animation * 2 * pi + i * 0.1) * radius * 0.3;
      final r = radius + morphOffset;

      final x = center.dx + r * cos(angle);
      final y = center.dy + r * sin(angle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_BlobPainter oldDelegate) {
    return oldDelegate.animation != animation;
  }
}
