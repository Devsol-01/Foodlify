import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart'; // ✅ Add this
import '../parts/collection_menu.dart';

const String kFontFamily = 'Satoshi';

class MoreCollectionsSheet extends StatelessWidget {
  final List<MoreItem> items;
  final ValueChanged<String>? onSelect;
  const MoreCollectionsSheet({super.key, required this.items, this.onSelect});

  @override
  Widget build(BuildContext context) {
    final pad = EdgeInsets.symmetric(
      horizontal: MediaQuery.of(context).size.width >= 720 ? 24 : 16,
    );

    return SafeArea(
      top: false,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(
              width: 44,
              height: 5,
              decoration: BoxDecoration(
                color: const Color(0xFFE5E5E7),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: pad,
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'More',
                      style: TextStyle(
                        fontFamily: kFontFamily,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1D1D1F),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: Color(0xFFE5E5E7)),
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                padding: EdgeInsets.fromLTRB(
                  pad.horizontal / 2,
                  8,
                  pad.horizontal / 2,
                  8,
                ),
                itemCount: items.length,
                separatorBuilder: (_, __) =>
                    const Divider(height: 1, color: Color(0xFFE5E5E7)),
                itemBuilder: (context, i) {
                  final it = items[i];
                  return ListTile(
                    onTap: () => onSelect?.call(it.token),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: MediaQuery.of(context).size.width >= 720
                          ? 8
                          : 4,
                    ),
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFFF5F5F6),
                      radius: 24,
                      child: SvgPicture.asset(
                        it.assetPath, // ✅ Path to SVG file
                        width: 24,
                        height: 24,
                      ),
                    ),
                    title: Text(
                      it.label,
                      style: const TextStyle(
                        fontFamily: kFontFamily,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1D1D1F),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
