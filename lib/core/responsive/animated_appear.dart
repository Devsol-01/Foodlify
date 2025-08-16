import 'package:flutter/material.dart';

class AnimatedAppear extends StatelessWidget {
  final Widget child;
  final Duration duration;
  final double offsetY;

  const AnimatedAppear({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 400),
    this.offsetY = 20,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween(begin: offsetY, end: 0.0),
      duration: duration,
      builder: (context, double value, childWidget) {
        return Transform.translate(
          offset: Offset(0, value),
          child: Opacity(
            opacity: 1 - (value / offsetY),
            child: childWidget,
          ),
        );
      },
      child: child,
    );
  }
}