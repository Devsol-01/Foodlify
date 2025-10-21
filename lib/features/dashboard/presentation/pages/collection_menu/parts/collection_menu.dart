import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:foodlify/core/constants/colors.dart';
import '../../../../../../core/widgets/search_filters/skeletons/collection_menu_skeleton.dart';
import 'collection_card.dart';
import '../sheet/more_collections_sheet.dart';

const String kFontFamily = 'Satoshi';

/// Public widget: renders exactly 6 collection tiles.
class CollectionMenu extends StatelessWidget {
  final List<CollectionItem> items; // show first 6 (or pad to 6)
  final List<MoreItem> moreItems; // appears in the sheet
  final ValueChanged<String>? onSelect;
  final EdgeInsets? padding;
  final bool loading; // show skeleton when true

  const CollectionMenu({
    super.key,
    required this.items,
    required this.moreItems,
    this.onSelect,
    this.padding,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    if (loading) return const CollectionMenuSkeleton();

    final width = MediaQuery.of(context).size.width;
    final isTablet = width >= 720;
    final cols = isTablet ? 4 : 3;
    final pad =
        padding ??
        EdgeInsets.symmetric(
          horizontal: isTablet ? 24 : 16,
          vertical: isTablet ? 14 : 12,
        );
    final gap = isTablet ? 17.0 : 12.0;

    final six = (items.length >= 6)
        ? items.take(6).toList()
        : [
            ...items,
            ...List.generate(
              6 - items.length,
              (i) => CollectionItem.placeholder(),
            ),
          ];

    return Container(
      // color: whiteColor,
      child: Padding(
        padding: pad,
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: six.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: cols,
            crossAxisSpacing: gap,
            mainAxisSpacing: gap,
            childAspectRatio: isTablet ? 1.35 : 1.32,
          ),
          itemBuilder: (context, i) {
            final it = six[i];
            final isMore = it.isMore;

            return CollectionCard(
              label: it.label,
              assetPath: it.assetPath,
              background: it.background,
              onTap: isMore
                  ? () => _openMore(context)
                  : (it.token == null ? null : () => onSelect?.call(it.token!)),
            );
          },
        ),
      ),
    );
  }

  void _openMore(BuildContext context) {
    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => MoreCollectionsSheet(
        items: moreItems,
        onSelect: (t) {
          Navigator.pop(context);
          onSelect?.call(t);
        },
      ),
    );
  }
}

/// Updated model for SVG assets.
class CollectionItem {
  final String label;
  final String assetPath; // SVG file path
  final Color background;
  final String? token;
  final bool isMore;

  CollectionItem({
    required this.label,
    required this.assetPath,
    required this.background,
    this.token,
    this.isMore = false,
  });

  factory CollectionItem.more({
    required String assetPath,
    Color background = const Color(0xFFF7EFD7),
  }) => CollectionItem(
    label: 'More',
    assetPath: assetPath,
    background: background,
    token: null,
    isMore: true,
  );

  factory CollectionItem.placeholder() => CollectionItem(
    label: '',
    assetPath: 'assets/icons/placeholder.svg',
    background: const Color(0xFFF5F5F6),
    token: null,
    isMore: false,
  );
}

/// Row item inside the “More” sheet.
class MoreItem {
  final String label;
  final String assetPath; // SVG chip image
  final String token;
  MoreItem({required this.label, required this.assetPath, required this.token});
}
