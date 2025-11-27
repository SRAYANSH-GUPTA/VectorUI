import 'package:flutter/material.dart';

class CharByCharText extends StatefulWidget {
  final String text;
  final TextStyle? textStyle;
  final Duration duration;
  final Duration charDelay;
  final Curve curve;
  final VoidCallback? onComplete;

  const CharByCharText({
    super.key,
    required this.text,
    this.textStyle,
    this.duration = const Duration(milliseconds: 50),
    this.charDelay = const Duration(milliseconds: 50),
    this.curve = Curves.easeOut,
    this.onComplete,
  });

  @override
  State<CharByCharText> createState() => _CharByCharTextState();
}

class _CharByCharTextState extends State<CharByCharText>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _opacityAnimations;
  late List<Animation<double>> _scaleAnimations;

  @override
  void initState() {
    super.initState();

    _controllers = List.generate(
      widget.text.length,
      (index) => AnimationController(
        duration: widget.duration,
        vsync: this,
      ),
    );

    _opacityAnimations = _controllers.map((controller) {
      return Tween<double>(
        begin: 0,
        end: 1,
      ).animate(CurvedAnimation(
        parent: controller,
        curve: widget.curve,
      ));
    }).toList();

    _scaleAnimations = _controllers.map((controller) {
      return Tween<double>(
        begin: 0,
        end: 1,
      ).animate(CurvedAnimation(
        parent: controller,
        curve: Curves.elasticOut,
      ));
    }).toList();

    _startAnimations();
  }

  void _startAnimations() {
    for (int i = 0; i < _controllers.length; i++) {
      Future.delayed(widget.charDelay * i, () {
        if (mounted) {
          _controllers[i].forward();
          if (i == _controllers.length - 1) {
            widget.onComplete?.call();
          }
        }
      });
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(widget.text.length, (index) {
        return AnimatedBuilder(
          animation: _controllers[index],
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimations[index].value,
              child: Opacity(
                opacity: _opacityAnimations[index].value,
                child: Text(
                  widget.text[index],
                  style: widget.textStyle,
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
