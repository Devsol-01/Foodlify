import 'package:flutter/material.dart';
import '../theme/tokens.dart';

class SFChip extends StatelessWidget {
  final String label;
  final bool selected;
  final bool showChevron; // keep for Sort/Price/Ratings
  final VoidCallback? onTap;

  const SFChip({
    super.key,
    required this.label,
    this.selected = false,
    this.showChevron = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final h = SFTokens.chipHeight(context);
    final r = BorderRadius.circular(h / 2);

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: h,
        padding: const EdgeInsets.symmetric(horizontal: 10), // tighter padding
        decoration: BoxDecoration(
          color: selected ? SFTokens.dark : SFTokens.greyBg,
          borderRadius: r,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: SFTokens.chipText(context, selected: selected)),
            if (showChevron) ...[
              const SizedBox(width: 4),
              Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 12,
                color: selected ? Colors.white : SFTokens.text,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
