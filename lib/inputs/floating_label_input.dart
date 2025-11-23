import 'package:flutter/material.dart';

class FloatingLabelInput extends StatefulWidget {
  final TextEditingController? controller;
  final String label;
  final String? hintText;
  final TextInputType? keyboardType;
  final bool obscureText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Color? focusedColor;
  final Color? unfocusedColor;
  final Color? fillColor;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onEditingComplete;
  final ValueChanged<String>? onSubmitted;

  const FloatingLabelInput({
    super.key,
    this.controller,
    required this.label,
    this.hintText,
    this.keyboardType,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.focusedColor,
    this.unfocusedColor,
    this.fillColor,
    this.onChanged,
    this.onEditingComplete,
    this.onSubmitted,
  });

  @override
  State<FloatingLabelInput> createState() => _FloatingLabelInputState();
}

class _FloatingLabelInputState extends State<FloatingLabelInput>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _labelAnimation;
  late Animation<double> _labelScaleAnimation;
  late FocusNode _focusNode;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _labelAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _labelScaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.85,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _focusNode.addListener(_handleFocusChange);
    widget.controller?.addListener(_handleTextChange);

    if (widget.controller?.text.isNotEmpty ?? false) {
      _hasText = true;
      _controller.value = 1.0;
    }
  }

  void _handleFocusChange() {
    if (_focusNode.hasFocus || _hasText) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  void _handleTextChange() {
    final hasText = widget.controller?.text.isNotEmpty ?? false;
    if (hasText != _hasText) {
      setState(() {
        _hasText = hasText;
      });
      _handleFocusChange();
    }
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _controller.dispose();
    widget.controller?.removeListener(_handleTextChange);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final focusedColor = widget.focusedColor ?? theme.primaryColor;
    final unfocusedColor = widget.unfocusedColor ?? Colors.grey;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: TextField(
                controller: widget.controller,
                focusNode: _focusNode,
                keyboardType: widget.keyboardType,
                obscureText: widget.obscureText,
                onChanged: widget.onChanged,
                onEditingComplete: widget.onEditingComplete,
                onSubmitted: widget.onSubmitted,
                decoration: InputDecoration(
                  hintText: _controller.value > 0.5 ? widget.hintText : null,
                  prefixIcon: widget.prefixIcon,
                  suffixIcon: widget.suffixIcon,
                  filled: true,
                  fillColor: widget.fillColor ?? Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 20,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: unfocusedColor,
                      width: 1,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: unfocusedColor,
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: focusedColor,
                      width: 2,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 12,
              top: 8 + (20 * (1 - _labelAnimation.value)),
              child: Transform.scale(
                scale: _labelScaleAnimation.value,
                alignment: Alignment.centerLeft,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  color: widget.fillColor ?? Colors.white,
                  child: Text(
                    widget.label,
                    style: TextStyle(
                      color: _focusNode.hasFocus
                          ? focusedColor
                          : unfocusedColor,
                      fontSize: 16,
                      fontWeight: _focusNode.hasFocus
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
