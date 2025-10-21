import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../core/constants/colors.dart';
import '../../../../../../core/constants/foodlify_style.dart';

class OrderHeaderCompact extends StatelessWidget {
  final String title;
  final double scale;

  /// If > 0 → shows "Clear cart" pill. If 0 → shows bell + coupon.
  final int cartItemCount;

  // Actions
  final VoidCallback? onClearCart;
  final VoidCallback? onTapBell;
  final VoidCallback? onTapCoupon;

  // Badges for bell/coupon (when cartItemCount == 0)
  final int bellCount;
  final int couponCount;

  // SVGs & colors (when cartItemCount == 0)
  final String? bellSvgAsset;
  final String? couponSvgAsset;
  final Color? bellColor; // defaults to primaryColor if null
  final Color? couponColor; // defaults to ticket/gold if null

  // Layout
  final EdgeInsets? padding;

  const OrderHeaderCompact({
    super.key,
    required this.title,
    required this.scale,
    required this.cartItemCount,
    this.onClearCart,
    this.onTapBell,
    this.onTapCoupon,
    this.bellCount = 0,
    this.couponCount = 0,
    this.bellSvgAsset,
    this.couponSvgAsset,
    this.bellColor,
    this.couponColor,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final showClear = cartItemCount > 0;

    return Padding(
      padding: padding ?? EdgeInsets.fromLTRB(16 * s, 8 * s, 16 * s, 8 * s),
      child: Row(
        children: [
          Text(
            title,
            style: sat(18 * s, w: FontWeight.w700, c: kText),
          ),
          const Spacer(),

          if (showClear)
            _ClearCartPill(onTap: onClearCart, s: s)
          else ...[
            _SvgCircleBadge(
              s: s,
              asset: bellSvgAsset ?? 'assets/icons/bell.svg',
              count: bellCount,
              iconColor: bellColor ?? primaryColor,
              onTap: onTapBell,
            ),
            SizedBox(width: 10 * s),
            _SvgCircleBadge(
              s: s,
              asset: couponSvgAsset ?? 'assets/icons/coupon.svg',
              count: couponCount,
              iconColor: couponColor ?? const Color(0xFFF6A704),
              onTap: onTapCoupon,
            ),
          ],
        ],
      ),
    );
  }
}

/// ── Helpers (kept private to this file) ─────────────────────────────────────

class _ClearCartPill extends StatelessWidget {
  final VoidCallback? onTap;
  final double s;
  const _ClearCartPill({required this.onTap, required this.s});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        height: 36 * s,
        padding: EdgeInsets.symmetric(horizontal: 14 * s),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F6),
          borderRadius: BorderRadius.circular(18),
        ),
        alignment: Alignment.center,
        child: Text(
          'Clear cart',
          style: sat(14 * s, w: FontWeight.w600, c: kText),
        ),
      ),
    );
  }
}

class _SvgCircleBadge extends StatelessWidget {
  final String asset;
  final int count;
  final Color iconColor;
  final VoidCallback? onTap;
  final double s;

  const _SvgCircleBadge({
    required this.asset,
    required this.count,
    required this.iconColor,
    required this.onTap,
    required this.s,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 42 * s,
            height: 42 * s,
            decoration: const BoxDecoration(
              color: Color(0xFFF7F7F7),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: SvgPicture.asset(
                asset,
                width: 20 * s,
                height: 20 * s,
                colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
              ),
            ),
          ),
          if (count > 0)
            Positioned(
              right: -2,
              top: -2,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 6 * s,
                  vertical: 2 * s,
                ),
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
                constraints: BoxConstraints(minWidth: 18 * s),
                alignment: Alignment.center,
                child: Text(
                  count > 9 ? '9+' : '$count',
                  style: TextStyle(
                    fontFamily: kFontFamily,
                    fontSize: 11 * s,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    height: 1,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
