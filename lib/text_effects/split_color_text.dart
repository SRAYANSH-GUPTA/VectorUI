import 'package:flutter/material.dart';

class SplitColorText extends StatefulWidget {
  final String text;
  final Color leftColor;
  final Color rightColor;
  final TextStyle? textStyle;
  final Duration duration;
  final bool animate;

  const SplitColorText({
    super.key,
    required this.text,
    this.leftColor = Colors.blue,
    this.rightColor = Colors.red,
    this.textStyle,
    this.duration = const Duration(seconds: 2),
    this.animate = true,
  });

  @override
  State<SplitColorText> createState() => _SplitColorTextState();
}

class _SplitColorTextState extends State<SplitColorText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );

    _animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    if (widget.animate) {
      _controller.repeat(reverse: true);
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
      animation: _animation,
      builder: (context, child) {
        return ShaderMask(
          shaderCallback: (bounds) {
            final splitPoint = widget.animate
                ? bounds.width * _animation.value
                : bounds.width / 2;

            return LinearGradient(
              colors: [widget.leftColor, widget.leftColor, widget.rightColor, widget.rightColor],
              stops: [
                0.0,
                splitPoint / bounds.width,
                splitPoint / bounds.width,
                1.0,
              ],
            ).createShader(bounds);
          },
          child: Text(
            widget.text,
            style: (widget.textStyle ?? const TextStyle(fontSize: 48, fontWeight: FontWeight.bold))
                .copyWith(color: Colors.white),
          ),
        );
      },
    );
  }
}
