import 'package:flutter/material.dart';

class ScrollText extends StatefulWidget {
  final List<String> texts;
  final TextStyle? textStyle;
  final Duration duration;
  final Duration pauseDuration;
  final TextAlign? textAlign;

  const ScrollText({
    super.key,
    required this.texts,
    this.textStyle,
    this.duration = const Duration(milliseconds: 500),
    this.pauseDuration = const Duration(seconds: 2),
    this.textAlign,
  });

  @override
  State<ScrollText> createState() => _ScrollTextState();
}

class _ScrollTextState extends State<ScrollText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  int _currentIndex = 0;
  int _nextIndex = 1;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0, -1),
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          _currentIndex = _nextIndex;
          _nextIndex = (_nextIndex + 1) % widget.texts.length;
        });
        _controller.reset();
        Future.delayed(widget.pauseDuration, () {
          if (mounted) {
            _controller.forward();
          }
        });
      }
    });

    Future.delayed(widget.pauseDuration, () {
      if (mounted) {
        _controller.forward();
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
    return ClipRect(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Stack(
            children: [
              SlideTransition(
                position: _slideAnimation,
                child: Text(
                  widget.texts[_currentIndex],
                  style: widget.textStyle,
                  textAlign: widget.textAlign,
                ),
              ),
              SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 1),
                  end: Offset.zero,
                ).animate(CurvedAnimation(
                  parent: _controller,
                  curve: Curves.easeInOut,
                )),
                child: Text(
                  widget.texts[_nextIndex],
                  style: widget.textStyle,
                  textAlign: widget.textAlign,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
