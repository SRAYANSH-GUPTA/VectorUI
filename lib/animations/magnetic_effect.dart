import 'package:flutter/material.dart';

class MagneticEffect extends StatefulWidget {
  final Widget child;
  final double magneticStrength;
  final Duration animationDuration;
  final double maxDistance;

  const MagneticEffect({
    super.key,
    required this.child,
    this.magneticStrength = 0.3,
    this.animationDuration = const Duration(milliseconds: 200),
    this.maxDistance = 100,
  });

  @override
  State<MagneticEffect> createState() => _MagneticEffectState();
}

class _MagneticEffectState extends State<MagneticEffect>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  Offset _targetOffset = Offset.zero;
  Offset _currentOffset = Offset.zero;
  Size _childSize = Size.zero;
  bool _isHovering = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    )..addListener(_updatePosition);
  }

  void _updatePosition() {
    setState(() {
      _currentOffset = Offset.lerp(
        _currentOffset,
        _targetOffset,
        _controller.value,
      )!;
    });
  }

  void _handleHover(PointerEvent event, BoxConstraints constraints) {
    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final localPosition = renderBox.globalToLocal(event.position);

    final center = Offset(
      constraints.maxWidth / 2,
      constraints.maxHeight / 2,
    );

    final distance = (localPosition - center).distance;

    if (distance < widget.maxDistance) {
      final direction = (localPosition - center) / distance;
      final strength = (1 - distance / widget.maxDistance) *
          widget.magneticStrength;

      setState(() {
        _targetOffset = direction * strength * widget.maxDistance;
        _isHovering = true;
      });

      _controller.forward(from: 0);
    }
  }

  void _handleExit(PointerEvent event) {
    setState(() {
      _targetOffset = Offset.zero;
      _isHovering = false;
    });
    _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return MouseRegion(
          onHover: (event) => _handleHover(event, constraints),
          onExit: _handleExit,
          child: AnimatedContainer(
            duration: widget.animationDuration,
            curve: Curves.easeOut,
            child: Transform.translate(
              offset: _currentOffset,
              child: AnimatedScale(
                scale: _isHovering ? 1.05 : 1.0,
                duration: widget.animationDuration,
                child: widget.child,
              ),
            ),
          ),
        );
      },
    );
  }
}
