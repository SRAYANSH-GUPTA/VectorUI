import 'package:flutter/material.dart';

class TextMorph extends StatefulWidget {
  final List<String> texts;
  final TextStyle? textStyle;
  final Duration morphDuration;
  final Duration pauseDuration;
  final TextAlign? textAlign;

  const TextMorph({
    super.key,
    required this.texts,
    this.textStyle,
    this.morphDuration = const Duration(milliseconds: 800),
    this.pauseDuration = const Duration(seconds: 2),
    this.textAlign,
  });

  @override
  State<TextMorph> createState() => _TextMorphState();
}

class _TextMorphState extends State<TextMorph>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  int _currentIndex = 0;
  int _nextIndex = 1;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      duration: widget.morphDuration,
      vsync: this,
    );

    _scaleController = AnimationController(
      duration: widget.morphDuration,
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 1,
      end: 0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    _scaleAnimation = Tween<double>(
      begin: 1,
      end: 0.8,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.easeInOut,
    ));

    _fadeController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          _currentIndex = _nextIndex;
          _nextIndex = (_nextIndex + 1) % widget.texts.length;
        });
        _fadeController.reverse().then((_) {
          _scaleController.reverse();
          Future.delayed(widget.pauseDuration, () {
            if (mounted) {
              _fadeController.forward();
              _scaleController.forward();
            }
          });
        });
      }
    });

    Future.delayed(widget.pauseDuration, () {
      if (mounted) {
        _fadeController.forward();
        _scaleController.forward();
      }
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_fadeController, _scaleController]),
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Opacity(
            opacity: 1 - _fadeAnimation.value,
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
