import 'package:flutter/material.dart';
import '../theme/tokens.dart';

/// Lighter/less prominent Reset chip
class SFResetChip extends StatelessWidget {
  final VoidCallback? onTap;
  const SFResetChip({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    final h = SFTokens.chipHeight(context);
    final r = BorderRadius.circular(h / 2);

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: h,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: SFTokens.bg,
          borderRadius: r,
          border: Border.all(color: SFTokens.line),
        ),
        child: Center(
          child: Text(
            'Reset',
            style: SFTokens.chipText(context).copyWith(
              fontWeight: FontWeight.w600,
              color: SFTokens.textSubtle, // reduced emphasis
            ),
          ),
        ),
      ),
    );
  }
}
