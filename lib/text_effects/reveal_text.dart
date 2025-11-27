import 'package:flutter/material.dart';

class RevealText extends StatefulWidget {
  final String text;
  final TextStyle? textStyle;
  final Duration duration;
  final RevealDirection direction;
  final Curve curve;
  final bool playOnMount;
  final TextAlign? textAlign;

  const RevealText({
    super.key,
    required this.text,
    this.textStyle,
    this.duration = const Duration(milliseconds: 800),
    this.direction = RevealDirection.leftToRight,
    this.curve = Curves.easeOut,
    this.playOnMount = true,
    this.textAlign,
  });

  @override
  State<RevealText> createState() => _RevealTextState();
}

class _RevealTextState extends State<RevealText>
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
      curve: widget.curve,
    ));

    if (widget.playOnMount) {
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
      animation: _animation,
      builder: (context, child) {
        return ClipRect(
          clipper: _RevealClipper(
            progress: _animation.value,
            direction: widget.direction,
          ),
          child: Text(
            widget.text,
            style: widget.textStyle,
            textAlign: widget.textAlign,
          ),
        );
      },
    );
  }
}

enum RevealDirection {
  leftToRight,
  rightToLeft,
  topToBottom,
  bottomToTop,
  center,
}

class _RevealClipper extends CustomClipper<Rect> {
  final double progress;
  final RevealDirection direction;

  _RevealClipper({
    required this.progress,
    required this.direction,
  });

  @override
  Rect getClip(Size size) {
    switch (direction) {
      case RevealDirection.leftToRight:
        return Rect.fromLTRB(0, 0, size.width * progress, size.height);
      case RevealDirection.rightToLeft:
        return Rect.fromLTRB(
          size.width * (1 - progress),
          0,
          size.width,
          size.height,
        );
      case RevealDirection.topToBottom:
        return Rect.fromLTRB(0, 0, size.width, size.height * progress);
      case RevealDirection.bottomToTop:
        return Rect.fromLTRB(
          0,
          size.height * (1 - progress),
          size.width,
          size.height,
        );
      case RevealDirection.center:
        final centerX = size.width / 2;
        final centerY = size.height / 2;
        final width = size.width * progress;
        final height = size.height * progress;
        return Rect.fromCenter(
          center: Offset(centerX, centerY),
          width: width,
          height: height,
        );
    }
  }

  @override
  bool shouldReclip(_RevealClipper oldClipper) {
    return oldClipper.progress != progress;
  }
}
