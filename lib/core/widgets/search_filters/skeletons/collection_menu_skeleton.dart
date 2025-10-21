import 'dart:math' as math;
import 'package:flutter/material.dart';

class CollectionMenuSkeleton extends StatelessWidget {
  const CollectionMenuSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final w =
        MediaQuery.of(context).size.width ?? MediaQuery.of(context).size.width;
    final isTablet = w >= 720;
    final cols = isTablet ? 4 : 3;
    final pad = EdgeInsets.symmetric(
      horizontal: isTablet ? 24 : 16,
      vertical: isTablet ? 14 : 12,
    );
    final gap = isTablet ? 16.0 : 12.0;

    Widget skeletonCard() => _Shimmer(
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFEDEDED),
          borderRadius: BorderRadius.circular(isTablet ? 20 : 16),
        ),
      ),
    );

    return Padding(
      padding: pad,
      child: LayoutBuilder(
        builder: (context, c) {
          final itemW = (c.maxWidth - gap * (cols - 1)) / cols;
          final itemH = itemW / (isTablet ? 1.35 : 1.32);
          return Wrap(
            runSpacing: gap,
            spacing: gap,
            children: List.generate(
              6,
              (_) =>
                  SizedBox(width: itemW, height: itemH, child: skeletonCard()),
            ),
          );
        },
      ),
    );
  }
}

/// Lightweight shimmer (no package)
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
        final base = const Color(0xFFE9E9E9);
        final hi = const Color(0xFFFDFDFD);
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
