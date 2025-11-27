import 'dart:math';
import 'package:flutter/material.dart';

class ScrambleText extends StatefulWidget {
  final String text;
  final TextStyle? textStyle;
  final Duration duration;
  final String characters;
  final bool playOnMount;
  final VoidCallback? onComplete;

  const ScrambleText({
    super.key,
    required this.text,
    this.textStyle,
    this.duration = const Duration(milliseconds: 1000),
    this.characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#\$%^&*()',
    this.playOnMount = true,
    this.onComplete,
  });

  @override
  State<ScrambleText> createState() => _ScrambleTextState();
}

class _ScrambleTextState extends State<ScrambleText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  String _displayText = '';
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _displayText = widget.text;

    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );

    _animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(_controller);

    _controller.addListener(_updateText);
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onComplete?.call();
      }
    });

    if (widget.playOnMount) {
      Future.delayed(Duration.zero, () => _controller.forward());
    }
  }

  void _updateText() {
    final progress = _animation.value;
    final revealedChars = (widget.text.length * progress).floor();

    setState(() {
      _displayText = '';
      for (int i = 0; i < widget.text.length; i++) {
        if (i < revealedChars) {
          _displayText += widget.text[i];
        } else {
          _displayText += widget.characters[
              _random.nextInt(widget.characters.length)];
        }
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
    return Text(
      _displayText,
      style: widget.textStyle,
    );
  }
}
