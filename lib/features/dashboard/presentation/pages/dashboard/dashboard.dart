import 'package:flutter/material.dart';
import 'package:foodlify/core/constants/colors.dart';

import '../../../../../core/widgets/header/home_header.dart';
import '../../../../../core/widgets/search_filters/search_filter_bar.dart';
import '../../widgets/grouped_feed.dart';
import '../collection_menu/parts/collection_menu.dart';
import '../coupon/coupons.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  /// Default: show all until a collection is tapped
  String selectedToken = 'all';

  // --- Collections (SVG) -----------------------------------------------------
  late final List<CollectionItem> _demoItems = <CollectionItem>[
    CollectionItem(
      label: 'Restaurant',
      assetPath: 'assets/icons/restaurant.svg',
      background: const Color(0xFFF0E6FF),
      token: 'restaurant',
    ),
    CollectionItem(
      label: 'Groceries',
      assetPath: 'assets/icons/grocery.svg',
      background: const Color(0xFFFBE7DB),
      token: 'grocery',
    ),
    CollectionItem(
      label: 'Pharmacies',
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
    MoreItem(label: 'Chinese',   assetPath: 'assets/more/chinese.svg', token: 'chinese'),
    MoreItem(label: 'Fast food', assetPath: 'assets/more/fastfood.svg', token: 'fast_food'),
    MoreItem(label: 'Local food',assetPath: 'assets/more/local.svg',    token: 'local_food'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FF),
      body: Column(
        children: [
          Container(height: 50, color: whiteColor,),
          // ───────────── Header
          HomeHeaderCompact(
            firstName: 'Daniel', // or null/'' for guest
            address: '20 Kofo Abayomi',
            locationSvgAsset: 'assets/icons/location_pin.svg',
            couponSvgAsset: 'assets/icons/coupon.svg',
            bagSvgAsset: 'assets/icons/bag_header.svg',
            couponCount: 12, // shows 9+
            cartCount: 2,
            onTapCoupon: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PromotionsPage(),
                ),
              );
            },
            onTapCart: () {},
            onTapDropdown: (_) => const AddressPickerPage(),
          ),
          const SizedBox(height: 10),

          // ───────────── Search + Filter
          SearchFilterBar(
            searchSvgAsset: 'assets/icons/search.svg',
            slidersSvgAsset: 'assets/icons/sliders.svg',
            sortSelected: false,
            priceSelected: true,
            offersSelected: true,
            ratingsSelected: false,
            onTapSort: () {},
            onTapPrice: () {},
            onTapOffers: () {},
            onTapRatings: () {},
            onResetAll: () {},
          ),
          const SizedBox(height: 10),

          // ───────────── Content
          Expanded(
            child: CustomScrollView(
              slivers: [
                // Collections grid
                SliverToBoxAdapter(
                  child: CollectionMenu(
                    items: _demoItems,
                    moreItems: _moreItems,
                    onSelect: (token) {
                      setState(() => selectedToken = token);
                      // TODO: feed/filter with selectedToken
                    },
                    // loading: true, // skeleton
                  ),
                ),

                // Token debug readout (remove later)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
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
                ),

                // Feed sections (products + vendors)
                // const GroupedFeedDemo(),

                // Bottom spacer
                const SliverToBoxAdapter(child: SizedBox(height: 24)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Minimal placeholder until your real page exists.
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