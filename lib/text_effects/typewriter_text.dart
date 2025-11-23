import 'package:flutter/material.dart';

class TypewriterText extends StatefulWidget {
  final String text;
  final TextStyle? textStyle;
  final Duration duration;
  final Duration? cursorBlinkDuration;
  final bool showCursor;
  final Color? cursorColor;
  final bool repeat;
  final VoidCallback? onComplete;
  final TextAlign? textAlign;

  const TypewriterText({
    super.key,
    required this.text,
    this.textStyle,
    this.duration = const Duration(milliseconds: 50),
    this.cursorBlinkDuration,
    this.showCursor = true,
    this.cursorColor,
    this.repeat = false,
    this.onComplete,
    this.textAlign,
  });

  @override
  State<TypewriterText> createState() => _TypewriterTextState();
}

class _TypewriterTextState extends State<TypewriterText>
    with TickerProviderStateMixin {
  late AnimationController _typeController;
  late AnimationController? _cursorController;
  String _displayedText = '';
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _typeController = AnimationController(
      duration: widget.duration * widget.text.length,
      vsync: this,
    );

    if (widget.showCursor && widget.cursorBlinkDuration != null) {
      _cursorController = AnimationController(
        duration: widget.cursorBlinkDuration,
        vsync: this,
      )..repeat(reverse: true);
    }

    _typeController.addListener(_updateText);
    _typeController.addStatusListener(_handleAnimationStatus);
    _typeController.forward();
  }

  void _updateText() {
    final progress = _typeController.value;
    final targetIndex = (progress * widget.text.length).floor();

    if (targetIndex != _currentIndex && targetIndex <= widget.text.length) {
      setState(() {
        _currentIndex = targetIndex;
        _displayedText = widget.text.substring(0, _currentIndex);
      });
    }
  }

  void _handleAnimationStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      if (widget.onComplete != null) {
        widget.onComplete!();
      }
      if (widget.repeat) {
        Future.delayed(const Duration(seconds: 1), () {
          if (mounted) {
            setState(() {
              _currentIndex = 0;
              _displayedText = '';
            });
            _typeController.forward(from: 0);
          }
        });
      }
    }
  }

  @override
  void dispose() {
    _typeController.dispose();
    _cursorController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = widget.textStyle ??
        const TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
        );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          _displayedText,
          style: style,
          textAlign: widget.textAlign,
        ),
        if (widget.showCursor)
          _cursorController != null
              ? AnimatedBuilder(
                  animation: _cursorController!,
                  builder: (context, child) {
                    return Opacity(
                      opacity: _cursorController!.value,
                      child: Container(
                        width: 2,
                        height: (style.fontSize ?? 32) * 1.2,
                        color: widget.cursorColor ?? style.color ?? Colors.black,
                      ),
                    );
                  },
                )
              : Container(
                  width: 2,
                  height: (style.fontSize ?? 32) * 1.2,
                  color: widget.cursorColor ?? style.color ?? Colors.black,
                ),
      ],
    );
  }
}
