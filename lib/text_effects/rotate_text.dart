import 'dart:math';
import 'package:flutter/material.dart';

class RotateText extends StatefulWidget {
  final List<String> texts;
  final TextStyle? textStyle;
  final Duration duration;
  final Duration pauseDuration;
  final TextAlign? textAlign;

  const RotateText({
    super.key,
    required this.texts,
    this.textStyle,
    this.duration = const Duration(milliseconds: 600),
    this.pauseDuration = const Duration(seconds: 2),
    this.textAlign,
  });

  @override
  State<RotateText> createState() => _RotateTextState();
}

class _RotateTextState extends State<RotateText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;
  late Animation<double> _opacityAnimation;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );

    _rotationAnimation = Tween<double>(
      begin: pi / 4,
      end: 0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _opacityAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    ));

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(widget.pauseDuration, () {
          if (mounted) {
            setState(() {
              _currentIndex = (_currentIndex + 1) % widget.texts.length;
            });
            _controller.forward(from: 0);
          }
        });
      }
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.rotate(
          angle: _rotationAnimation.value,
          child: Opacity(
            opacity: _opacityAnimation.value,
            child: Text(
              widget.texts[_currentIndex],
              style: widget.textStyle,
              textAlign: widget.textAlign,
            ),
          ),
        );
      },
    );
  }
}
