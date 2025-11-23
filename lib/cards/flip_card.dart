import 'dart:math';
import 'package:flutter/material.dart';

class FlipCard extends StatefulWidget {
  final Widget front;
  final Widget back;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;
  final Duration flipDuration;
  final FlipDirection flipDirection;
  final bool flipOnTap;

  const FlipCard({
    super.key,
    required this.front,
    required this.back,
    this.width,
    this.height,
    this.borderRadius,
    this.flipDuration = const Duration(milliseconds: 600),
    this.flipDirection = FlipDirection.horizontal,
    this.flipOnTap = true,
  });

  @override
  State<FlipCard> createState() => _FlipCardState();
}

class _FlipCardState extends State<FlipCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _flipAnimation;
  bool _showFront = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.flipDuration,
      vsync: this,
    );
    _flipAnimation = Tween<double>(
      begin: 0,
      end: pi,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _flip() {
    if (_showFront) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
    setState(() {
      _showFront = !_showFront;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.flipOnTap ? _flip : null,
      child: AnimatedBuilder(
        animation: _flipAnimation,
        builder: (context, child) {
          final angle = _flipAnimation.value;
          final transform = Matrix4.identity()
            ..setEntry(3, 2, 0.001);

          if (widget.flipDirection == FlipDirection.horizontal) {
            transform.rotateY(angle);
          } else {
            transform.rotateX(angle);
          }

          final isFrontVisible = angle < pi / 2;

          return Transform(
            transform: transform,
            alignment: Alignment.center,
            child: isFrontVisible
                ? _buildCard(widget.front)
                : Transform(
                    transform: Matrix4.identity()
                      ..rotateY(pi)
                      ..rotateX(widget.flipDirection == FlipDirection.vertical ? pi : 0),
                    alignment: Alignment.center,
                    child: _buildCard(widget.back),
                  ),
          );
        },
      ),
    );
  }

  Widget _buildCard(Widget child) {
    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        borderRadius: widget.borderRadius ?? BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: widget.borderRadius ?? BorderRadius.circular(16),
        child: child,
      ),
    );
  }
}

enum FlipDirection {
  horizontal,
  vertical,
}
