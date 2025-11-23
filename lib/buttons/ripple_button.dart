import 'package:flutter/material.dart';

class RippleButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? rippleColor;
  final Color? textColor;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;
  final Duration rippleDuration;
  final Widget? icon;

  const RippleButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.rippleColor,
    this.textColor,
    this.width,
    this.height = 50,
    this.borderRadius,
    this.rippleDuration = const Duration(milliseconds: 600),
    this.icon,
  });

  @override
  State<RippleButton> createState() => _RippleButtonState();
}

class _RippleButtonState extends State<RippleButton>
    with TickerProviderStateMixin {
  final List<AnimationController> _controllers = [];
  final List<Animation<double>> _animations = [];
  final List<Offset> _ripplePositions = [];
  bool _isHovered = false;

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _addRipple(Offset position) {
    final controller = AnimationController(
      duration: widget.rippleDuration,
      vsync: this,
    );

    final animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: Curves.easeOut,
    ));

    setState(() {
      _controllers.add(controller);
      _animations.add(animation);
      _ripplePositions.add(position);
    });

    controller.forward().then((_) {
      setState(() {
        final index = _controllers.indexOf(controller);
        _controllers.removeAt(index);
        _animations.removeAt(index);
        _ripplePositions.removeAt(index);
        controller.dispose();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bgColor = widget.backgroundColor ?? theme.primaryColor;
    final ripColor = widget.rippleColor ?? Colors.white;
    final txtColor = widget.textColor ?? Colors.white;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTapDown: (details) {
          _addRipple(details.localPosition);
        },
        onTap: widget.onPressed,
        child: AnimatedScale(
          scale: _isHovered ? 1.05 : 1.0,
          duration: const Duration(milliseconds: 200),
          child: Container(
            width: widget.width,
            height: widget.height,
            decoration: BoxDecoration(
              borderRadius: widget.borderRadius ?? BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: widget.borderRadius ?? BorderRadius.circular(12),
              child: Stack(
                children: [
                  Container(
                    color: bgColor,
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (widget.icon != null) ...[
                            widget.icon!,
                            const SizedBox(width: 8),
                          ],
                          Text(
                            widget.text,
                            style: TextStyle(
                              color: txtColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  ..._animations.asMap().entries.map((entry) {
                    final index = entry.key;
                    final animation = entry.value;
                    final position = _ripplePositions[index];

                    return AnimatedBuilder(
                      animation: animation,
                      builder: (context, child) {
                        return Positioned.fill(
                          child: CustomPaint(
                            painter: _RipplePainter(
                              position: position,
                              radius: animation.value * 200,
                              color: ripColor.withOpacity(0.5 * (1 - animation.value)),
                            ),
                          ),
                        );
                      },
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RipplePainter extends CustomPainter {
  final Offset position;
  final double radius;
  final Color color;

  _RipplePainter({
    required this.position,
    required this.radius,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    canvas.drawCircle(position, radius, paint);
  }

  @override
  bool shouldRepaint(_RipplePainter oldDelegate) {
    return oldDelegate.radius != radius ||
        oldDelegate.position != position ||
        oldDelegate.color != color;
  }
}
