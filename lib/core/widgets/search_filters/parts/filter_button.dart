import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../theme/tokens.dart';

/// Filter button: black pill with icon + "Filter" text
class SFFilterButton extends StatelessWidget {
  final String? slidersSvgAsset;
  final VoidCallback? onPressed;

  const SFFilterButton({super.key, this.slidersSvgAsset, this.onPressed});

  @override
  Widget build(BuildContext context) {
    final h = SFTokens.chipHeight(context);
    final r = BorderRadius.circular(h / 4);

    return GestureDetector(
      onTap: onPressed,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: h,
        padding: const EdgeInsets.symmetric(horizontal: 12), // space for text
        decoration: BoxDecoration(color: SFTokens.dark, borderRadius: r),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Filter',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 6),
            slidersSvgAsset != null
                ? SvgPicture.asset(
                    slidersSvgAsset!,
                    width: 18,
                    height: 18,
                    color: Colors.white,
                  )
                : const Icon(Icons.tune, size: 18, color: Colors.white),
          ],
        ),
      ),
    );
  }
}
