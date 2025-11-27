import 'dart:math';
import 'package:flutter/material.dart';

class FlipText extends StatefulWidget {
  final List<String> texts;
  final TextStyle? textStyle;
  final Duration flipDuration;
  final Duration pauseDuration;
  final Axis flipAxis;
  final TextAlign? textAlign;

  const FlipText({
    super.key,
    required this.texts,
    this.textStyle,
    this.flipDuration = const Duration(milliseconds: 600),
    this.pauseDuration = const Duration(seconds: 2),
    this.flipAxis = Axis.vertical,
    this.textAlign,
  });

  @override
  State<FlipText> createState() => _FlipTextState();
}

class _FlipTextState extends State<FlipText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.flipDuration,
      vsync: this,
    );

    _animation = Tween<double>(
      begin: 0,
      end: pi,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          _currentIndex = (_currentIndex + 1) % widget.texts.length;
        });
        _controller.reset();
        Future.delayed(widget.pauseDuration, () {
          if (mounted) {
            _controller.forward();
          }
        });
      }
    });

    Future.delayed(widget.pauseDuration, () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final angle = _animation.value;
        final isFirstHalf = angle < pi / 2;

        final transform = Matrix4.identity()
          ..setEntry(3, 2, 0.001);

        if (widget.flipAxis == Axis.vertical) {
          transform.rotateX(angle);
        } else {
          transform.rotateY(angle);
        }

        return Transform(
          transform: transform,
          alignment: Alignment.center,
          child: Text(
            isFirstHalf
                ? widget.texts[_currentIndex]
                : widget.texts[(_currentIndex + 1) % widget.texts.length],
            style: widget.textStyle,
            textAlign: widget.textAlign,
          ),
        );
      },
    );
  }
}
