import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

const String kFontFamily = 'Satoshi';

/// Compact header (no avatar) with fixed vertical rhythm.
/// - Row: [LocationIcon  Address  Chevron]  .....  [CouponPill  CartPill]
/// - Greeting row above address (optional if firstName is null/empty)
class HomeHeaderCompact extends StatelessWidget {
  // Data
  final String? firstName; // null/'' => no greeting row
  final String address;

  // Assets
  final String? locationSvgAsset; // e.g. assets/icons/location_pin.svg
  final String? couponSvgAsset; // e.g. assets/icons/coupon.svg
  final String? bagSvgAsset; // e.g. assets/icons/header_bag.svg

  // Counts
  final int? couponCount; // 0..9 or "9+"
  final int? cartCount;

  // Actions
  final VoidCallback? onTapCoupon;
  final VoidCallback? onTapCart;
  final WidgetBuilder? onTapDropdown; // page builder to open on chevron tap

  // Layout
  final EdgeInsets? padding; // outer padding
  final double? height; // total header height (fixed)
  final bool reduceMotion;

  const HomeHeaderCompact({
    super.key,
    this.firstName,
    required this.address,
    this.locationSvgAsset,
    this.couponSvgAsset,
    this.bagSvgAsset,
    this.couponCount,
    this.cartCount,
    this.onTapCoupon,
    this.onTapCart,
    this.onTapDropdown,
    this.padding,
    this.height,
    this.reduceMotion = false,
  });

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isTablet = w >= 720;

    // Fixed vertical metrics so height stays consistent across devices
    final double totalH = height ?? (isTablet ? 92 : 84);
    final EdgeInsets pad =
        padding ?? EdgeInsets.symmetric(horizontal: isTablet ? 28 : 16);

    // Typography — BASE sizes: hello=12, address=14
    final helloStyle = TextStyle(
      fontFamily: kFontFamily,
      fontSize: 12 * (isTablet ? 1.1 : 1.0),
      fontWeight: FontWeight.w500,
      color: const Color(0xFF4C4C4C),
      height: 1.1,
    );
    final addrStyle = TextStyle(
      fontFamily: kFontFamily,
      fontSize: 14 * (isTablet ? 1.1 : 1.0),
      fontWeight: FontWeight.w700,
      color: const Color(0xFF2C2C2C),
      height: 1.2,
    );

    final pinSize = isTablet ? 18.0 : 16.0;
    final chevronSize = isTablet ? 20.0 : 18.0;

    // Right pill sizes
    final pillH = isTablet ? 38.0 : 32.0;
    final pillPadH = isTablet ? 14.0 : 12.0;
    final pillIcon = isTablet ? 18.0 : 16.0;
    final pillText = isTablet ? 14.0 : 12.0;

    return Container(
      color: const Color(0xFFFFFFFF),
      height: totalH, // 🔒 fixed height
      padding: pad,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center, // 🔒 vertical alignment
        children: [
          // LEFT: (optional) Greeting stacked above address row
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment
                  .center, // centers vertically within fixed height
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if ((firstName ?? '').trim().isNotEmpty) ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Circular avatar
                      CircleAvatar(
                        radius: 16, // adjust size as needed
                        backgroundColor: const Color(0xFFFFEFE9),
                        child: Text(
                          (firstName!.trim().isNotEmpty
                              ? firstName![0].toUpperCase()
                              : ''),
                          style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8), // space between avatar & text
                      // "Hello, Name" text
                      Expanded(
                        child: Text(
                          'Hello, ${firstName!.trim()}',
                          style: helloStyle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                ],

                // Location icon → Address → Chevron (tight row)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (locationSvgAsset != null) ...[
                      SvgPicture.asset(
                        locationSvgAsset!,
                        width: pinSize,
                        height: pinSize,
                      ),
                      const SizedBox(width: 8),
                    ],
                    Expanded(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              address,
                              style: addrStyle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (onTapDropdown != null)
                            _TapScale(
                              onTap: () => _pushWithFadeSlide(
                                context,
                                onTapDropdown!,
                                reduceMotion,
                              ),
                              child: Icon(
                                Icons.keyboard_arrow_down_rounded,
                                size: chevronSize,
                                color: const Color(0xFF4C4C4C),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          // RIGHT: Coupon & Cart pills
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _Pill(
                height: pillH,
                padH: pillPadH,
                countLabel: _countLabel(couponCount),
                svgAsset: couponSvgAsset,
                iconColor: const Color(0xFFF6A704),
                iconSize: pillIcon,
                textSize: pillText,
                onTap: onTapCoupon,
              ),
              const SizedBox(width: 10),
              _Pill(
                height: pillH,
                padH: pillPadH,
                countLabel: _countLabel(cartCount),
                svgAsset: bagSvgAsset,
                iconColor: const Color(0xFFFF5A1F),
                iconSize: pillIcon,
                textSize: pillText,
                onTap: onTapCart,
              ),
            ],
          ),
        ],
      ),
    );
  }

  static String _countLabel(int? v) {
    if (v == null) return '';
    if (v > 9) return '9+';
    return '$v';
  }
}

class _Pill extends StatelessWidget {
  final double height;
  final double padH;
  final String countLabel;
  final String? svgAsset;
  final Color iconColor;
  final double iconSize;
  final double textSize;
  final VoidCallback? onTap;

  const _Pill({
    required this.height,
    required this.padH,
    required this.countLabel,
    required this.svgAsset,
    required this.iconColor,
    required this.iconSize,
    required this.textSize,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final child = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (countLabel.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: Text(
              countLabel,
              style: TextStyle(
                fontFamily: kFontFamily,
                fontSize: textSize,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF3C3C3C),
              ),
            ),
          ),
        if (svgAsset != null)
          SvgPicture.asset(
            svgAsset!,
            width: iconSize,
            height: iconSize,
            color: iconColor,
          ),
      ],
    );

    return _TapScale(
      onTap: onTap,
      child: Container(
        height: height,
        padding: EdgeInsets.symmetric(horizontal: padH),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F6),
          borderRadius: BorderRadius.circular(height / 2),
        ),
        child: Center(child: child),
      ),
    );
  }
}

class _TapScale extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  const _TapScale({required this.child, this.onTap});

  @override
  State<_TapScale> createState() => _TapScaleState();
}

class _TapScaleState extends State<_TapScale> {
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: widget.onTap != null
          ? (_) => setState(() => _scale = 0.96)
          : null,
      onTapCancel: widget.onTap != null
          ? () => setState(() => _scale = 1.0)
          : null,
      onTapUp: widget.onTap != null
          ? (_) => setState(() => _scale = 1.0)
          : null,
      onTap: widget.onTap,
      child: AnimatedScale(
        duration: const Duration(milliseconds: 120),
        scale: _scale,
        child: widget.child,
      ),
    );
  }
}

void _pushWithFadeSlide(
  BuildContext context,
  WidgetBuilder builder,
  bool reduceMotion,
) {
  if (reduceMotion) {
    Navigator.of(context).push(MaterialPageRoute(builder: builder));
    return;
  }

  Navigator.of(context).push(
    PageRouteBuilder(
      pageBuilder: (routeContext, __, ___) => builder(routeContext),
      transitionDuration: const Duration(milliseconds: 260),
      transitionsBuilder: (_, anim, __, child) {
        final fade = CurvedAnimation(parent: anim, curve: Curves.easeOutCubic);
        final slide = Tween<Offset>(
          begin: const Offset(0, 0.04),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic));

        return FadeTransition(
          opacity: fade,
          child: SlideTransition(position: slide, child: child),
        );
      },
    ),
  );
}
