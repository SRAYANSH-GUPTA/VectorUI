import 'package:flutter/material.dart';

class SplitText extends StatefulWidget {
  final String text;
  final TextStyle? textStyle;
  final Duration duration;
  final Duration staggerDelay;
  final Curve curve;
  final bool playOnMount;

  const SplitText({
    super.key,
    required this.text,
    this.textStyle,
    this.duration = const Duration(milliseconds: 600),
    this.staggerDelay = const Duration(milliseconds: 50),
    this.curve = Curves.easeOut,
    this.playOnMount = true,
  });

  @override
  State<SplitText> createState() => _SplitTextState();
}

class _SplitTextState extends State<SplitText>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _slideAnimations;
  late List<Animation<double>> _opacityAnimations;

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

    _slideAnimations = _controllers.map((controller) {
      return Tween<double>(
        begin: 50,
        end: 0,
      ).animate(CurvedAnimation(
        parent: controller,
        curve: widget.curve,
      ));
    }).toList();

    _opacityAnimations = _controllers.map((controller) {
      return Tween<double>(
        begin: 0,
        end: 1,
      ).animate(CurvedAnimation(
        parent: controller,
        curve: widget.curve,
      ));
    }).toList();

    if (widget.playOnMount) {
      _startAnimations();
    }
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
        return AnimatedBuilder(
          animation: _controllers[index],
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(0, _slideAnimations[index].value),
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
