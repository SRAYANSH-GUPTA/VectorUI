import 'dart:math';
import 'package:flutter/material.dart';

class GlitchText extends StatefulWidget {
  final String text;
  final TextStyle? textStyle;
  final Duration glitchDuration;
  final Duration glitchInterval;
  final Color? glitchColor1;
  final Color? glitchColor2;
  final double maxOffset;

  const GlitchText({
    super.key,
    required this.text,
    this.textStyle,
    this.glitchDuration = const Duration(milliseconds: 300),
    this.glitchInterval = const Duration(seconds: 3),
    this.glitchColor1,
    this.glitchColor2,
    this.maxOffset = 5,
  });

  @override
  State<GlitchText> createState() => _GlitchTextState();
}

class _GlitchTextState extends State<GlitchText>
    with TickerProviderStateMixin {
  late AnimationController _glitchController;
  late AnimationController _intervalController;
  final Random _random = Random();
  bool _isGlitching = false;

  @override
  void initState() {
    super.initState();
    _glitchController = AnimationController(
      duration: widget.glitchDuration,
      vsync: this,
    );

    _intervalController = AnimationController(
      duration: widget.glitchInterval,
      vsync: this,
    )..repeat();

    _intervalController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _triggerGlitch();
      }
    });
  }

  void _triggerGlitch() {
    setState(() {
      _isGlitching = true;
    });
    _glitchController.forward(from: 0).then((_) {
      setState(() {
        _isGlitching = false;
      });
    });
  }

  @override
  void dispose() {
    _glitchController.dispose();
    _intervalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isGlitching) {
      return Text(
        widget.text,
        style: widget.textStyle ??
            const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
      );
    }

    return AnimatedBuilder(
      animation: _glitchController,
      builder: (context, child) {
        final color1 = widget.glitchColor1 ?? Colors.red;
        final color2 = widget.glitchColor2 ?? Colors.blue;
        final baseStyle = widget.textStyle ??
            const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
            );

        return Stack(
          children: [
            Transform.translate(
              offset: Offset(
                _random.nextDouble() * widget.maxOffset - widget.maxOffset / 2,
                _random.nextDouble() * widget.maxOffset - widget.maxOffset / 2,
              ),
              child: Text(
                widget.text,
                style: baseStyle.copyWith(
                  color: color1.withOpacity(0.8),
                ),
              ),
            ),
            Transform.translate(
              offset: Offset(
                _random.nextDouble() * widget.maxOffset - widget.maxOffset / 2,
                _random.nextDouble() * widget.maxOffset - widget.maxOffset / 2,
              ),
              child: Text(
                widget.text,
                style: baseStyle.copyWith(
                  color: color2.withOpacity(0.8),
                ),
              ),
            ),
            Text(
              widget.text,
              style: baseStyle,
            ),
          ],
        );
      },
    );
  }
}
