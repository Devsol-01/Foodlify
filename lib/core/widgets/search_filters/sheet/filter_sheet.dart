import 'package:flutter/material.dart';
import '../theme/tokens.dart';

class SFFilterSheet extends StatelessWidget {
  final Widget? body; // optional: you can pass a Column of sections later
  final VoidCallback? onReset;
  final VoidCallback? onApply;
  final String title;

  const SFFilterSheet({
    super.key,
    this.body,
    this.onReset,
    this.onApply,
    this.title = 'Filters',
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        decoration: const BoxDecoration(
          color: SFTokens.bg,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle
            const SizedBox(height: 8),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: SFTokens.line,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 12),

            // Title
            Padding(
              padding: SFTokens.horizontalPad(context),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontFamily: kFontFamily,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: SFTokens.text,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Body (scrollable)
            Flexible(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  left: SFTokens.horizontalPad(context).horizontal / 2,
                  right: SFTokens.horizontalPad(context).horizontal / 2,
                  bottom: 90,
                  top: 8,
                ),
                child: body ?? const SizedBox.shrink(),
              ),
            ),

            // Sticky footer
            Container(
              padding: EdgeInsets.fromLTRB(
                SFTokens.horizontalPad(context).left,
                10,
                SFTokens.horizontalPad(context).right,
                10 + MediaQuery.of(context).padding.bottom,
              ),
              decoration: const BoxDecoration(
                color: SFTokens.bg,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x11000000),
                    blurRadius: 10,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onReset,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        side: const BorderSide(color: SFTokens.line),
                      ),
                      child: Text(
                        'Reset',
                        style: SFTokens.filterButtonText(context),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: onApply,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: SFTokens.dark,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Apply',
                        style: SFTokens.filterButtonText(
                          context,
                          inverse: true,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
