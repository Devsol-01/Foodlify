import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../theme/tokens.dart';

class SFSearchInput extends StatelessWidget {
  final TextEditingController? controller;
  final String? hint;
  final String? searchSvgAsset;
  final ValueChanged<String>? onSubmitted;

  const SFSearchInput({
    super.key,
    this.controller,
    this.hint,
    this.searchSvgAsset,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    final h = SFTokens.inputHeight(context);
    final r = BorderRadius.circular(h / 4);

    return Container(
      height: h,
      decoration: BoxDecoration(
        color: SFTokens.bg,
        borderRadius: r,
        border: Border.all(color: SFTokens.line),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        children: [
          if (searchSvgAsset != null) ...[
            SvgPicture.asset(
              searchSvgAsset!,
              width: 22,
              height: 22,
              color: SFTokens.textSubtle,
            ),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: TextField(
              controller: controller,
              onSubmitted: onSubmitted,
              style: SFTokens.inputHint(context).copyWith(color: SFTokens.text),
              decoration: InputDecoration(
                hintText: hint ?? 'Search restaurants or drinks',
                hintStyle: SFTokens.inputHint(context),
                isCollapsed: true,
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
