import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/tokens.dart';

class SearchFilterSkeleton extends StatelessWidget {
  const SearchFilterSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final pad = SFTokens.horizontalPad(context);
    final inputH = SFTokens.inputHeight(context);
    final chipH = SFTokens.chipHeight(context);

    Widget box({required double w, required double h, double r = 12}) =>
        _Shimmer(
          child: Container(
            width: w,
            height: h,
            decoration: BoxDecoration(
              color: const Color(0xFFE9E9E9),
              borderRadius: BorderRadius.circular(r),
            ),
          ),
        );

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(pad.left, 0, pad.right, 0),
          child: Row(
            children: [
              Expanded(
                child: box(w: double.infinity, h: inputH, r: inputH / 2),
              ),
              const SizedBox(width: SFTokens.hGap),
              box(w: 96, h: chipH, r: chipH / 2),
            ],
          ),
        ),
        const SizedBox(height: SFTokens.vGap),
        SizedBox(
          height: chipH,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: pad.left),
            itemBuilder: (_, __) => box(w: 100, h: chipH, r: chipH / 2),
            separatorBuilder: (_, __) => const SizedBox(width: SFTokens.hGap),
            itemCount: 4,
          ),
        ),
      ],
    );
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
            transform: const GradientRotation(8 * math.pi / 180),
          ).createShader(r),
          child: widget.child,
        );
      },
    );
  }
}
