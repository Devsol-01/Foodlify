import 'package:flutter/material.dart';
import '../theme/tokens.dart';
import 'filter_chip.dart';
import 'reset_chip.dart';

class SFChipsScroller extends StatelessWidget {
  final bool showReset;
  final VoidCallback? onReset;
  final bool sortSelected;
  final bool priceSelected;
  final bool offersSelected;
  final bool ratingsSelected;
  final VoidCallback? onTapSort;
  final VoidCallback? onTapPrice;
  final VoidCallback? onTapOffers;
  final VoidCallback? onTapRatings;

  const SFChipsScroller({
    super.key,
    this.showReset = false,
    this.onReset,
    this.sortSelected = false,
    this.priceSelected = false,
    this.offersSelected = false,
    this.ratingsSelected = false,
    this.onTapSort,
    this.onTapPrice,
    this.onTapOffers,
    this.onTapRatings,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: SFTokens.chipHeight(context),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(
          horizontal: SFTokens.horizontalPad(context).left,
        ),
        children: [
          if (showReset) ...[
            SFResetChip(onTap: onReset),
            const SizedBox(width: SFTokens.hGap),
          ],
          SFChip(label: 'Deals', selected: sortSelected, onTap: onTapSort),
          const SizedBox(width: SFTokens.hGap),
          SFChip(label: 'Combo', selected: priceSelected, onTap: onTapPrice),
          const SizedBox(width: SFTokens.hGap),
          SFChip(
            label: 'Best Offers',
            selected: offersSelected,
            showChevron: false,
            onTap: onTapOffers,
          ),
          const SizedBox(width: SFTokens.hGap),
          SFChip(
            label: 'Ratings',
            selected: ratingsSelected,
            onTap: onTapRatings,
          ),
        ],
      ),
    );
  }
}
