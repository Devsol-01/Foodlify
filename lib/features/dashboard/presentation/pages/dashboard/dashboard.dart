import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/widgets/header/home_header.dart';
import '../../../../../core/widgets/search_filters/search_filter_bar.dart';
import '../collection_menu/parts/collection_menu.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  /// Default: show all products until user taps a collection
  String selectedToken = 'all';
  late final List<CollectionItem> _demoItems = <CollectionItem>[
    CollectionItem(
      label: 'Restaurant',
      assetPath: 'assets/icons/restaurant.svg',
      background: const Color(0xFFF0E6FF),
      token: 'restaurant',
    ),
    CollectionItem(
      label: 'Grocery',
      assetPath: 'assets/icons/grocery.svg',
      background: const Color(0xFFFBE7DB),
      token: 'grocery',
    ),
    CollectionItem(
      label: 'Pharmacy',
      assetPath: 'assets/icons/pharmacy.svg',
      background: const Color(0xFFE9F3FF),
      token: 'pharmacy',
    ),
    CollectionItem(
      label: 'Shopping Mall',
      assetPath: 'assets/icons/mall.svg',
      background: const Color(0xFFE8F7F0),
      token: 'mall',
    ),
    CollectionItem(
      label: 'Kitchen',
      assetPath: 'assets/icons/kitchen.svg',
      background: const Color(0xFFF9E6E8),
      token: 'kitchen',
    ),
    CollectionItem.more(
      assetPath: 'assets/icons/more.svg',
      background: const Color(0xFFF7EFD7),
    ),
  ];

  late final List<MoreItem> _moreItems = <MoreItem>[
    MoreItem(
      label: 'Chinese',
      assetPath: 'assets/more/chinese.svg',
      token: 'chinese',
    ),
    MoreItem(
      label: 'Fast food',
      assetPath: 'assets/more/fastfood.svg',
      token: 'fast_food',
    ),
    MoreItem(
      label: 'Local food',
      assetPath: 'assets/more/local.svg',
      token: 'local_food',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FF),
      body: SafeArea(
        child: Column(
          children: [
            // ───────────────── Header
            HomeHeaderCompact(
              firstName: 'Daniel', // or null/'' for guest
              address: '20 Kofo Abayomi',
              locationSvgAsset: 'assets/icons/location_pin.svg',
              couponSvgAsset: 'assets/icons/coupon.svg',
              bagSvgAsset: 'assets/icons/bag_header.svg',
              couponCount: 12, // shows 9+
              cartCount: 2,
              onTapCoupon: () {},
              onTapCart: () {},
              onTapDropdown: (_) => const AddressPickerPage(),
              // height: 88, // optional override
            ),
            const SizedBox(height: 10),

            // ───────────────── Search + Filter
            SearchFilterBar(
              searchSvgAsset: 'assets/icons/search.svg',
              slidersSvgAsset: 'assets/icons/sliders.svg',
              // activeFilterCount: 2, // icon-only now; leave commented
              sortSelected: false,
              priceSelected: true, // paints the "Price" chip black
              offersSelected: true,
              ratingsSelected: false,
              onTapSort: () {}, // open small selector or bottom sheet
              onTapPrice: () {},
              onTapOffers: () {},
              onTapRatings: () {},
              onResetAll: () {}, // shows Reset chip when provided + selected
            ),
            const SizedBox(height: 10),

            // ───────────────── Page content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.zero,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Collections (3 columns mobile / 4 columns tablet)
                    // Set loading: true to show the skeleton
                    CollectionMenu(
                      items: _demoItems,
                      moreItems: _moreItems,
                      onSelect: (token) {
                        setState(() => selectedToken = token);

                        // TODO: hand token to your loader/filter
                        // e.g. context.read<FeedCubit>().applyCollection(selectedToken);
                      },
                      // loading: true, // uncomment to display skeleton while fetching
                    ),

                    const SizedBox(height: 16),

                    // Example area to visualize current selection (replace with your feed/list)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        'Current token: $selectedToken',
                        style: const TextStyle(
                          fontFamily: 'Satoshi',
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF4C4C4C),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // … add additional sections (promos, lists, etc.)
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Minimal placeholder to avoid unresolved reference until you build it.
class AddressPickerPage extends StatelessWidget {
  const AddressPickerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'Address Picker',
          style: TextStyle(
            fontFamily: 'Satoshi',
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}