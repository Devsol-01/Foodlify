// lib/core/widgets/nav/bottom_nav.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../core/constants/colors.dart';
import 'home_bottom_nav_screen.dart';

const String kFontFamily = 'Satoshi';

class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onChanged;
  final Color? background;
  final Color? activeColor; // defaults to Theme.of(context).primaryColor
  final Color? inactiveColor; // defaults to Colors.grey
  final Color? tapOverlay; // light grey tap feedback
  final EdgeInsets? padding;

  final List<NavSpec> items;

  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onChanged,
    required this.items,
    this.background,
    this.activeColor,
    this.inactiveColor,
    this.tapOverlay,
    this.padding,
  }) : assert(items.length >= 2);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bg = background ?? const Color(0xFFF7F7F8);
    final active = activeColor ?? primaryColor;
    final inactive = inactiveColor ?? const Color(0xFFB8B8B8);
    final overlay = tapOverlay ?? const Color(0xFFEDEDED);

    // Responsive sizes
    final width = MediaQuery.of(context).size.width;
    final isTablet = width >= 720;
    final iconSize = isTablet ? 28.0 : 24.0;
    final fontSize = isTablet ? 14.0 : 12.0;
    final pad =
        padding ??
        EdgeInsets.only(
          left: isTablet ? 24 : 12,
          right: isTablet ? 24 : 12,
          top: isTablet ? 10 : 8,
          bottom: isTablet ? 10 : 8,
        );

    return SafeArea(
      top: false,
      child: Container(
        color: bg,
        padding: pad,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(items.length, (i) {
            final item = items[i];
            final selected = i == currentIndex;

            return _NavItem(
              label: item.label,
              svgAsset: item.svgAsset,
              selected: selected,
              onTap: () => onChanged(i),
              iconSize: iconSize,
              fontSize: fontSize,
              activeColor: active,
              inactiveColor: inactive,
              overlayColor: overlay,
            );
          }),
        ),
      ),
    );
  }
}

class _NavItem extends StatefulWidget {
  final String label;
  final String svgAsset;
  final bool selected;
  final VoidCallback onTap;
  final double iconSize;
  final double fontSize;
  final Color activeColor;
  final Color inactiveColor;
  final Color overlayColor;

  const _NavItem({
    required this.label,
    required this.svgAsset,
    required this.selected,
    required this.onTap,
    required this.iconSize,
    required this.fontSize,
    required this.activeColor,
    required this.inactiveColor,
    required this.overlayColor,
  });

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    final color = widget.selected ? widget.activeColor : widget.inactiveColor;

    final icon = SvgPicture.asset(
      widget.svgAsset,
      width: widget.iconSize,
      height: widget.iconSize,
      color: color,
    );

    final label = Text(
      widget.label,
      style: TextStyle(
        fontFamily: kFontFamily,
        fontSize: widget.fontSize,
        fontWeight: FontWeight.w600,
        color: color,
      ),
    );

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _scale = 0.96),
      onTapCancel: () => setState(() => _scale = 1.0),
      onTapUp: (_) => setState(() => _scale = 1.0),
      onTap: widget.onTap,
      child: AnimatedScale(
        duration: const Duration(milliseconds: 110),
        scale: _scale,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            color: _scale < 1.0
                ? widget.overlayColor
                : Colors.transparent, // light grey on press
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Small color/position animation on selection
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOutCubic,
                margin: EdgeInsets.only(bottom: widget.selected ? 4 : 6),
                child: icon,
              ),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOutCubic,
                style: TextStyle(
                  fontFamily: kFontFamily,
                  fontSize: widget.fontSize,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
                child: label,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NavSpec {
  final String label;
  final String svgAsset;
  const NavSpec(this.label, this.svgAsset);
}
