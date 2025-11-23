import 'dart:ui';
import 'package:flutter/material.dart';

class BlurText extends StatefulWidget {
  final String text;
  final TextStyle? textStyle;
  final Duration animationDuration;
  final double maxBlur;
  final bool autoAnimate;
  final TextAlign? textAlign;

  const BlurText({
    super.key,
    required this.text,
    this.textStyle,
    this.animationDuration = const Duration(milliseconds: 1000),
    this.maxBlur = 10,
    this.autoAnimate = true,
    this.textAlign,
  });

  @override
  State<BlurText> createState() => _BlurTextState();
}

class _BlurTextState extends State<BlurText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _blurAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    _blurAnimation = Tween<double>(
      begin: widget.maxBlur,
      end: 0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    if (widget.autoAnimate) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _blurAnimation,
      builder: (context, child) {
        return ImageFiltered(
          imageFilter: ImageFilter.blur(
            sigmaX: _blurAnimation.value,
            sigmaY: _blurAnimation.value,
          ),
          child: Text(
            widget.text,
            style: widget.textStyle ??
                const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
            textAlign: widget.textAlign,
          ),
        );
      },
    );
  }
}
