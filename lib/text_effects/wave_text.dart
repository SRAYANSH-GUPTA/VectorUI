import 'dart:math';
import 'package:flutter/material.dart';

class WaveText extends StatefulWidget {
  final String text;
  final TextStyle? textStyle;
  final Duration animationDuration;
  final double waveHeight;
  final bool repeat;

  const WaveText({
    super.key,
    required this.text,
    this.textStyle,
    this.animationDuration = const Duration(milliseconds: 2000),
    this.waveHeight = 10,
    this.repeat = true,
  });

  @override
  State<WaveText> createState() => _WaveTextState();
}

class _WaveTextState extends State<WaveText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    if (widget.repeat) {
      _controller.repeat();
    } else {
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
      animation: _controller,
      builder: (context, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(
            widget.text.length,
            (index) {
              final char = widget.text[index];
              final offset = sin((_controller.value * 2 * pi) -
                      (index * 0.5)) *
                  widget.waveHeight;

              return Transform.translate(
                offset: Offset(0, offset),
                child: Text(
                  char,
                  style: widget.textStyle ??
                      const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
