import 'dart:math';
import 'package:flutter/material.dart';

class RippleGrid extends StatefulWidget {
  final Widget? child;
  final int gridColumns;
  final int gridRows;
  final Color? rippleColor;
  final Color? gridColor;
  final Duration rippleDuration;
  final bool interactive;

  const RippleGrid({
    super.key,
    this.child,
    this.gridColumns = 20,
    this.gridRows = 20,
    this.rippleColor,
    this.gridColor,
    this.rippleDuration = const Duration(milliseconds: 1500),
    this.interactive = true,
  });

  @override
  State<RippleGrid> createState() => _RippleGridState();
}

class _RippleGridState extends State<RippleGrid>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<RippleData> _ripples = [];
  Offset? _lastTapPosition;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat();

    _controller.addListener(_updateRipples);
  }

  void _updateRipples() {
    setState(() {
      _ripples.removeWhere((ripple) {
        ripple.progress += 0.016 / (widget.rippleDuration.inMilliseconds / 1000);
        return ripple.progress >= 1.0;
      });
    });
  }

  void _handleTap(TapDownDetails details) {
    if (!widget.interactive) return;

    setState(() {
      _ripples.add(RippleData(
        position: details.localPosition,
        progress: 0,
      ));
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _handleTap,
      child: Stack(
        children: [
          CustomPaint(
            painter: _RippleGridPainter(
              gridColumns: widget.gridColumns,
              gridRows: widget.gridRows,
              ripples: _ripples,
              rippleColor: widget.rippleColor ?? Colors.blue,
              gridColor: widget.gridColor ?? Colors.grey.withOpacity(0.2),
            ),
            child: Container(),
          ),
          if (widget.child != null) widget.child!,
        ],
      ),
    );
  }
}

class RippleData {
  final Offset position;
  double progress;

  RippleData({
    required this.position,
    required this.progress,
  });
}

class _RippleGridPainter extends CustomPainter {
  final int gridColumns;
  final int gridRows;
  final List<RippleData> ripples;
  final Color rippleColor;
  final Color gridColor;

  _RippleGridPainter({
    required this.gridColumns,
    required this.gridRows,
    required this.ripples,
    required this.rippleColor,
    required this.gridColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cellWidth = size.width / gridColumns;
    final cellHeight = size.height / gridRows;

    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    for (int i = 0; i <= gridColumns; i++) {
      canvas.drawLine(
        Offset(i * cellWidth, 0),
        Offset(i * cellWidth, size.height),
        gridPaint,
      );
    }

    for (int i = 0; i <= gridRows; i++) {
      canvas.drawLine(
        Offset(0, i * cellHeight),
        Offset(size.width, i * cellHeight),
        gridPaint,
      );
    }

    for (var ripple in ripples) {
      final maxRadius = sqrt(size.width * size.width + size.height * size.height);
      final currentRadius = maxRadius * ripple.progress;

      for (int row = 0; row < gridRows; row++) {
        for (int col = 0; col < gridColumns; col++) {
          final cellCenter = Offset(
            col * cellWidth + cellWidth / 2,
            row * cellHeight + cellHeight / 2,
          );

          final distance = (cellCenter - ripple.position).distance;
          final rippleEdge = currentRadius;
          final rippleWidth = maxRadius * 0.2;

          if (distance >= rippleEdge - rippleWidth && distance <= rippleEdge) {
            final intensity = 1 - ((distance - (rippleEdge - rippleWidth)) / rippleWidth);
            final opacity = intensity * (1 - ripple.progress);

            final cellPaint = Paint()
              ..color = rippleColor.withOpacity(opacity * 0.6)
              ..style = PaintingStyle.fill;

            canvas.drawRect(
              Rect.fromLTWH(
                col * cellWidth,
                row * cellHeight,
                cellWidth,
                cellHeight,
              ),
              cellPaint,
            );
          }
        }
      }
    }
  }

  @override
  bool shouldRepaint(_RippleGridPainter oldDelegate) => true;
}
