
import 'package:flutter/material.dart';

import '../../../../../../core/widgets/search_filters/parts/chips_scroller.dart';
import '../../../../../../core/widgets/search_filters/parts/filter_button.dart';
import '../../../../../../core/widgets/search_filters/parts/search_input.dart';
import '../../../../../../core/widgets/search_filters/sheet/filter_sheet.dart';
import '../../../../../../core/widgets/search_filters/theme/tokens.dart';

class StoreFilterBar extends StatelessWidget {
  // Search
  final TextEditingController? searchController;
  final String? searchSvgAsset;

  // Filter icon-only button
  final String? slidersSvgAsset;

  // Chip states (UI only)
  final bool sortSelected;
  final bool priceSelected;
  final bool offersSelected;
  final bool ratingsSelected;

  // Callbacks
  final VoidCallback? onTapSort;
  final VoidCallback? onTapPrice;
  final VoidCallback? onTapOffers;
  final VoidCallback? onTapRatings;
  final VoidCallback? onResetAll;

  const StoreFilterBar({
    super.key,
    this.searchController,
    this.searchSvgAsset,
    this.slidersSvgAsset,
    this.sortSelected = false,
    this.priceSelected = false,
    this.offersSelected = false,
    this.ratingsSelected = false,
    this.onTapSort,
    this.onTapPrice,
    this.onTapOffers,
    this.onTapRatings,
    this.onResetAll,
  });

  void _openFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const SFFilterSheet(), // UI shell only for now
    );
  }

  @override
  Widget build(BuildContext context) {
    final pad = SFTokens.horizontalPad(context);

    return Container(
      color: Colors.white,                         // white background
      padding: EdgeInsets.symmetric(vertical: 12),// top/bottom padding requested
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Top row: Search + icon-only Filter
          Padding(
            padding: EdgeInsets.fromLTRB(pad.left, 0, pad.right, 0),
            child: Row(
              children: [
                Expanded(
                  child: SFSearchInput(
                    controller: searchController,
                    searchSvgAsset: searchSvgAsset,
                  ),
                ),
                const SizedBox(width: SFTokens.hGap),
                SFFilterButton(
                  slidersSvgAsset: slidersSvgAsset,
                  onPressed: () => _openFilterSheet(context),
                ),
              ],
            ),
          ),
          const SizedBox(height: SFTokens.vGap),
          // Chips row
          // SFChipsScroller(
          //   showReset: (onResetAll != null) &&
          //       (sortSelected || priceSelected || offersSelected || ratingsSelected),
          //   onReset: onResetAll,
          //   sortSelected: sortSelected,
          //   priceSelected: priceSelected,
          //   offersSelected: offersSelected,
          //   ratingsSelected: ratingsSelected,
          //   onTapSort: onTapSort,
          //   onTapPrice: onTapPrice,
          //   onTapOffers: onTapOffers,
          //   onTapRatings: onTapRatings,
          // ),
        ],
      ),
    );
  }
}