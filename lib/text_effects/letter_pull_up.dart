import 'package:flutter/material.dart';

class LetterPullUp extends StatefulWidget {
  final String text;
  final TextStyle? textStyle;
  final Duration duration;
  final Duration staggerDelay;
  final Curve curve;

  const LetterPullUp({
    super.key,
    required this.text,
    this.textStyle,
    this.duration = const Duration(milliseconds: 500),
    this.staggerDelay = const Duration(milliseconds: 50),
    this.curve = Curves.easeOut,
  });

  @override
  State<LetterPullUp> createState() => _LetterPullUpState();
}

class _LetterPullUpState extends State<LetterPullUp>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<Offset>> _animations;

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

    _animations = _controllers
        .map(
          (controller) => Tween<Offset>(
            begin: const Offset(0, 1),
            end: Offset.zero,
          ).animate(CurvedAnimation(
            parent: controller,
            curve: widget.curve,
          )),
        )
        .toList();

    _startAnimations();
  }

  void _startAnimations() {
    for (int i = 0; i < _controllers.length; i++) {
      Future.delayed(widget.staggerDelay * i, () {
        if (mounted) {
          _controllers[i].forward();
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
        return ClipRect(
          child: AnimatedBuilder(
            animation: _animations[index],
            builder: (context, child) {
              return FractionalTranslation(
                translation: _animations[index].value,
                child: Opacity(
                  opacity: 1 - _animations[index].value.dy.abs(),
                  child: Text(
                    widget.text[index],
                    style: widget.textStyle,
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
