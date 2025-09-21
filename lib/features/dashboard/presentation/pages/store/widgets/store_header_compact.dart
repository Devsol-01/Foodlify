import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

const String kFontFamily = 'Satoshi';

/// ─────────────────────────────────────────────────────────────────────────
/// STORE HEADER (Title + Bell + Cart), with optional full-width Search field.
/// ─────────────────────────────────────────────────────────────────────────

class StoreHeaderCompact extends StatelessWidget {
  final String title;

  // assets
  final String? bellSvgAsset;
  final String? bagSvgAsset;

  // counts (null/0 => hide)
  final int? bellCount;
  final int? cartCount;

  // actions
  final VoidCallback? onTapBell;
  final VoidCallback? onTapCart;

  // layout
  final EdgeInsets? padding; // horizontal padding around header row
  final double? height;      // header row height

  const StoreHeaderCompact({
    super.key,
    this.title = 'Store',
    this.bellSvgAsset,
    this.bagSvgAsset,
    this.bellCount,
    this.cartCount,
    this.onTapBell,
    this.onTapCart,
    this.padding,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isTablet = w >= 720;

    final double totalH = height ?? (isTablet ? 72 : 64);
    final EdgeInsets pad =
        padding ?? EdgeInsets.symmetric(horizontal: isTablet ? 24 : 16);

    final titleStyle = TextStyle(
      fontFamily: kFontFamily,
      fontSize: isTablet ? 22 : 18,
      fontWeight: FontWeight.w600,
      color: const Color(0xFF0A0A0A),
      height: 1.1,
    );

    final double pillSize = isTablet ? 44 : 40;
    final double iconSize = isTablet ? 20 : 18;

    return Container(
      color: Colors.white,
      height: totalH,
      padding: pad,
      child: Row(
        children: [
          Text(title, style: titleStyle),
          const Spacer(),
          if (bellSvgAsset != null)
            _IconPill(
              size: pillSize,
              iconSize: iconSize,
              svgAsset: bellSvgAsset!,
              count: bellCount ?? 0,
              onTap: onTapBell,
            ),
          SizedBox(width: isTablet ? 10 : 8),
          if (bagSvgAsset != null)
            _IconPill(
              size: pillSize,
              iconSize: iconSize,
              svgAsset: bagSvgAsset!,
              count: cartCount ?? 0,
              onTap: onTapCart,
            ),
        ],
      ),
    );
  }
}

/// Small circular pill with an SVG and optional numeric badge (9+ cap).
class _IconPill extends StatelessWidget {
  final double size;
  final double iconSize;
  final String svgAsset;
  final int count;
  final VoidCallback? onTap;

  const _IconPill({
    required this.size,
    required this.iconSize,
    required this.svgAsset,
    required this.count,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F6),
              borderRadius: BorderRadius.circular(size / 2),
            ),
            child: Center(
              child: SvgPicture.asset(
                svgAsset,
                width: iconSize,
                height: iconSize,
              ),
            ),
          ),
          if (count > 0)
            Positioned(
              right: -2,
              top: -2,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF5A1F),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
                constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                child: Text(
                  count > 9 ? '9+' : '$count',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: kFontFamily,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    height: 1.0,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// ─────────────────────────────────────────────────────────────────────────
/// Full-width search input that matches header padding (edge-to-edge inside it)
/// No extra filter chips/tags — just the field.
/// ─────────────────────────────────────────────────────────────────────────
class StoreSearchBar extends StatelessWidget {
  final EdgeInsets? padding;         // keep same horizontal as header for perfect align
  final String hintText;
  final String searchSvgAsset;       // left icon
  final String slidersSvgAsset;      // right icon (filters icon)
  final VoidCallback? onTapSliders;  // tap on right icon
  final TextEditingController? controller;

  const StoreSearchBar({
    super.key,
    this.padding,
    this.hintText = 'Search stores or products',
    required this.searchSvgAsset,
    required this.slidersSvgAsset,
    this.onTapSliders,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isTablet = w >= 720;

    final EdgeInsets pad =
        padding ?? EdgeInsets.symmetric(horizontal: isTablet ? 24 : 16);

    final double h = isTablet ? 48 : 44;
    final double r = isTablet ? 26 : 24;
    final double icon = isTablet ? 20 : 18;
    final double fs = isTablet ? 15 : 14;

    return Padding(
      padding: EdgeInsets.fromLTRB(pad.left, 0, pad.right, 0),
      child: Container(
        height: h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(r),
          border: Border.all(color: const Color(0x11000000)), // subtle stroke
          boxShadow: const [
            BoxShadow(
              color: Color(0x0F000000),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        padding: EdgeInsets.symmetric(horizontal: isTablet ? 14 : 12),
        child: Row(
          children: [
            SvgPicture.asset(searchSvgAsset, width: icon, height: icon),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: controller,
                decoration: InputDecoration(
                  hintText: hintText,
                  hintStyle: TextStyle(
                    fontFamily: kFontFamily,
                    fontSize: fs.toDouble(),
                    color: const Color(0xFF5C5C5C),
                  ),
                  border: InputBorder.none,
                  isCollapsed: true,
                ),
                style: TextStyle(
                  fontFamily: kFontFamily,
                  fontSize: (fs + 1).toDouble(),
                  color: const Color(0xFF222222),
                ),
              ),
            ),
            // InkResponse(
            //   radius: 22,
            //   onTap: onTapSliders,
            //   child: SvgPicture.asset(slidersSvgAsset, width: icon, height: icon),
            // ),
          ],
        ),
      ),
    );
  }
}