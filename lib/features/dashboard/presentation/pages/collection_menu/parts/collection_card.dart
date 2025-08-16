import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

const String kFontFamily = 'Satoshi';

class CollectionCard extends StatelessWidget {
  final String label;
  final String assetPath; // can be SVG or PNG/JPG
  final bool isSvg;
  final Color background;
  final VoidCallback? onTap;

  const CollectionCard({
    super.key,
    required this.label,
    required this.assetPath,
    required this.background,
    this.onTap,
    this.isSvg = false, // default to false (normal image)
  });

  @override
  Widget build(BuildContext context) {
    print(this.assetPath);
    final w = MediaQuery.of(context).size.width;
    final isTablet = w >= 720;
    final r = BorderRadius.circular(isTablet ? 20 : 16);

    return InkWell(
      onTap: onTap,
      borderRadius: r,
      child: Ink(
        decoration: BoxDecoration(color: background, borderRadius: r),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isTablet ? 14 : 12,
            vertical: isTablet ? 16 : 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Center(
                  child: SvgPicture.asset(
                    assetPath,
                    width: isTablet ? 120 : 90,
                    height: isTablet ? 92 : 72,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: kFontFamily,
                  fontSize: isTablet ? 18 : 12,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF1D1D1F),
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
