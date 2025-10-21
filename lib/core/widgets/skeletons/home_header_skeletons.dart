import 'dart:math' as math;

import 'package:flutter/material.dart';

/// ───────────────────────────────────────────────
/// SKELETON + SHIMMER (no packages)
/// ───────────────────────────────────────────────

class HomeHeaderSkeleton extends StatelessWidget {
  final bool reduceMotion;
  const HomeHeaderSkeleton({super.key, this.reduceMotion = false});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isTablet = w >= 720;
    final pad = EdgeInsets.symmetric(
      horizontal: isTablet ? 28 : 16,
      vertical: isTablet ? 18 : 12,
    );

    return Container(
      color: const Color(0xFFF7F7F8),
      padding: pad,
      child: Row(
        children: [
          _SkCircle(size: isTablet ? 44 : 36, animated: !reduceMotion),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SkLine(
                  width: 140,
                  height: isTablet ? 14 : 12,
                  animated: !reduceMotion,
                  margin: const EdgeInsets.only(bottom: 8),
                ),
                Row(
                  children: [
                    _SkBox(
                      width: 16,
                      height: 16,
                      radius: 8,
                      animated: !reduceMotion,
                      margin: const EdgeInsets.only(right: 6),
                    ),
                    Expanded(
                      child: _SkLine(
                        height: isTablet ? 22 : 18,
                        radius: 8,
                        animated: !reduceMotion,
                      ),
                    ),
                    const SizedBox(width: 18),
                    _SkBox(
                      width: 18,
                      height: 18,
                      radius: 6,
                      animated: !reduceMotion,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          _SkBox(
            width: isTablet ? 66 : 56,
            height: isTablet ? 38 : 32,
            radius: 20,
            animated: !reduceMotion,
            margin: const EdgeInsets.only(right: 10),
          ),
          _SkBox(
            width: isTablet ? 52 : 46,
            height: isTablet ? 38 : 32,
            radius: 20,
            animated: !reduceMotion,
          ),
        ],
      ),
    );
  }
}

class _SkBox extends StatelessWidget {
  final double width, height, radius;
  final bool animated;
  final EdgeInsets? margin;
  const _SkBox({
    required this.width,
    required this.height,
    this.radius = 10,
    this.animated = true,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    final box = Container(
      width: width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        color: const Color(0xFFE9E9E9),
        borderRadius: BorderRadius.circular(radius),
      ),
    );
    return animated ? _Shimmer(child: box) : box;
  }
}

class _SkLine extends _SkBox {
  const _SkLine({
    super.width = double.infinity,
    super.height = 12,
    super.radius = 6,
    super.animated = true,
    super.margin,
  });
}

class _SkCircle extends StatelessWidget {
  final double size;
  final bool animated;
  const _SkCircle({required this.size, this.animated = true});

  @override
  Widget build(BuildContext context) {
    final c = Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: Color(0xFFE9E9E9),
        shape: BoxShape.circle,
      ),
    );
    return animated ? _Shimmer(child: c) : c;
  }
}

class _Shimmer extends StatefulWidget {
  final Widget child;
  const _Shimmer({required this.child});
  @override
  State<_Shimmer> createState() => _ShimmerState();
}

class _ShimmerState extends State<_Shimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat();
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, __) {
        final base = const Color(0xFFEDEDED);
        final hi = const Color(0xFFFFFFFF);
        return ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (r) => LinearGradient(
            begin: Alignment(-1, 0),
            end: Alignment(2, 0),
            colors: [base, hi, base],
            stops: const [0.35, 0.5, 0.65],
            transform: GradientRotation(8 * math.pi / 180),
          ).createShader(r),
          child: widget.child,
        );
      },
    );
  }
}
