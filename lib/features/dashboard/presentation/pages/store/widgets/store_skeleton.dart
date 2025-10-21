import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';

const _kBG = Color(0xFFF7F7FF);

/// ─────────────────────────────────────────────────────────────────────────
/// Lightweight shimmer (no package)
/// ─────────────────────────────────────────────────────────────────────────
class Shimmer extends StatefulWidget {
  final Widget child;
  final Duration duration;
  const Shimmer({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 1400),
  });

  @override
  State<Shimmer> createState() => _ShimmerState();
}

class _ShimmerState extends State<Shimmer> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.duration,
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
        final t = _c.value;
        // slide gradient left -> right
        final double dx = lerpDouble(-1.0, 2.0, t)!;
        return ShaderMask(
          shaderCallback: (r) {
            final w = r.width;
            final gWidth = math.max(40.0, w * .25);
            return LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              stops: const [0.0, 0.5, 1.0],
              colors: const [
                Color(0xFFEAEAF1),
                Color(0xFFF5F5FB),
                Color(0xFFEAEAF1),
              ],
              // move by translating the rect
            ).createShader(Rect.fromLTWH(dx * gWidth, 0, gWidth, r.height));
          },
          blendMode: BlendMode.srcATop,
          child: widget.child,
        );
      },
    );
  }
}

/// Rounded grey block used everywhere in skeletons
class _Block extends StatelessWidget {
  final double width, height, radius;
  const _Block({required this.width, required this.height, this.radius = 14});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFFEDEDED),
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

/// ─────────────────────────────────────────────────────────────────────────
/// Store page SKELETON (mirrors your layout)
/// ─────────────────────────────────────────────────────────────────────────
class StorePageSkeleton extends StatelessWidget {
  const StorePageSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final s = MediaQuery.of(context).size.width / 390.0;

    return Scaffold(
      backgroundColor: _kBG,
      body: SafeArea(
        child: Shimmer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header: "Store" + two pills (bell/cart)
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 16 * s,
                  vertical: 12 * s,
                ),
                child: Row(
                  children: [
                    _Block(width: 90 * s, height: 26 * s, radius: 8),
                    const Spacer(),
                    _Block(width: 40 * s, height: 40 * s, radius: 20),
                    SizedBox(width: 10 * s),
                    _Block(width: 40 * s, height: 40 * s, radius: 20),
                  ],
                ),
              ),

              // Search row: search field + filter pill
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16 * s),
                child: Row(
                  children: [
                    Expanded(
                      child: _Block(
                        width: double.infinity,
                        height: 44 * s,
                        radius: 22,
                      ),
                    ),
                    SizedBox(width: 10 * s),
                    _Block(width: 84 * s, height: 44 * s, radius: 14),
                  ],
                ),
              ),

              SizedBox(height: 14 * s),

              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Categories (4–5 pastel pills)
                      SizedBox(
                        height: 80 * s,
                        child: ListView.separated(
                          padding: EdgeInsets.symmetric(horizontal: 12 * s),
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (_, __) => _Block(
                            width: 120 * s,
                            height: 72 * s,
                            radius: 16,
                          ),
                          separatorBuilder: (_, __) => SizedBox(width: 10 * s),
                          itemCount: 5,
                        ),
                      ),

                      SizedBox(height: 16 * s),

                      // "Shops near you" title
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16 * s),
                        child: _Block(
                          width: 180 * s,
                          height: 22 * s,
                          radius: 6,
                        ),
                      ),
                      SizedBox(height: 10 * s),

                      // Shops near you — white cards (match real UI size)
                      SizedBox(
                        height: 160 * s,
                        child: ListView.separated(
                          padding: EdgeInsets.symmetric(horizontal: 16 * s),
                          scrollDirection: Axis.horizontal,
                          itemCount: 5,
                          separatorBuilder: (_, __) => SizedBox(width: 14 * s),
                          itemBuilder: (_, __) => Container(
                            width: 140 * s,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16 * s),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x0F000000),
                                  blurRadius: 8,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            padding: EdgeInsets.all(12 * s),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _Block(
                                  width: 44 * s,
                                  height: 44 * s,
                                  radius: 22,
                                ), // circle avatar
                                SizedBox(height: 10 * s),
                                _Block(
                                  width: 110 * s,
                                  height: 14 * s,
                                  radius: 6,
                                ),
                                SizedBox(height: 6 * s),
                                _Block(
                                  width: 70 * s,
                                  height: 12 * s,
                                  radius: 6,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 18 * s),

                      // Save big on groceries — title + See more
                      Padding(
                        padding: EdgeInsets.fromLTRB(16 * s, 0, 16 * s, 10 * s),
                        child: Row(
                          children: [
                            _Block(width: 210 * s, height: 22 * s, radius: 6),
                            const Spacer(),
                            _Block(width: 70 * s, height: 16 * s, radius: 6),
                          ],
                        ),
                      ),

                      // Save big – banner cards
                      SizedBox(
                        height: 160 * s,
                        child: ListView.separated(
                          padding: EdgeInsets.symmetric(horizontal: 16 * s),
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (_, __) => _BannerSkeletonCard(scale: s),
                          separatorBuilder: (_, __) => SizedBox(width: 12 * s),
                          itemCount: 4,
                        ),
                      ),

                      SizedBox(height: 18 * s),

                      // Popular near you — title + See more
                      Padding(
                        padding: EdgeInsets.fromLTRB(16 * s, 0, 16 * s, 10 * s),
                        child: Row(
                          children: [
                            _Block(width: 190 * s, height: 22 * s, radius: 6),
                            const Spacer(),
                            _Block(width: 70 * s, height: 16 * s, radius: 6),
                          ],
                        ),
                      ),

                      // Popular – banner cards
                      SizedBox(
                        height: 160 * s,
                        child: ListView.separated(
                          padding: EdgeInsets.symmetric(horizontal: 16 * s),
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (_, __) => _BannerSkeletonCard(scale: s),
                          separatorBuilder: (_, __) => SizedBox(width: 12 * s),
                          itemCount: 4,
                        ),
                      ),

                      SizedBox(height: 24 * s),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Banner skeleton that matches your real _BannerCard footprint
class _BannerSkeletonCard extends StatelessWidget {
  final double scale;
  const _BannerSkeletonCard({required this.scale});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220 * scale,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16 * scale),
        boxShadow: const [
          BoxShadow(
            color: Color(0x11000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Expanded(child: Container(color: const Color(0xFFEDEDED))),
          Padding(
            padding: EdgeInsets.fromLTRB(
              12 * scale,
              8 * scale,
              12 * scale,
              10 * scale,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Block(width: 170 * scale, height: 14 * scale, radius: 6),
                SizedBox(height: 6 * scale),
                _Block(width: 120 * scale, height: 12 * scale, radius: 6),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
