import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:foodlify/core/constants/colors.dart'; // primaryColor, kText, kSub, whiteColor, sat()

class VendorPage extends StatelessWidget {
  const VendorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final s = MediaQuery.of(context).size.width / 390.0;

    // fixed heights (rounded to whole px so Sliver geometry is valid)
    final double headerH = (56 * s).roundToDouble(); // app bar row
    final double searchH =
        (12 *
                    s // top pad
                    +
                46 *
                    s // search box
                    +
                12 *
                    s // gap
                    +
                42 *
                    s // tabs row
                    +
                10 * s) // bottom pad
            .roundToDouble();

    return Scaffold(
      backgroundColor: whiteColor,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // ───────── Sticky header (“Five Guys”)
            SliverAppBar(
              pinned: true,
              elevation: 0,
              backgroundColor: Colors.white,
              toolbarHeight: headerH,
              automaticallyImplyLeading: false,
              titleSpacing: 0,
              title: _HeaderRow(scale: s),
            ),

            // ───────── Sticky “card” with Search + Tabs
            SliverPersistentHeader(
              pinned: true,
              delegate: _FixedHeaderDelegate(
                height: searchH,
                child: _SearchTabsCard(scale: s),
              ),
            ),

            // small break (your screenshot shows a clear gap)
            SliverToBoxAdapter(child: SizedBox(height: 8 * s)),

            // ───────── Menu list (sample data)
            SliverList(
              delegate: SliverChildListDelegate.fixed([
                _MenuRow(
                  scale: s,
                  title: 'Tokio Smash Burger',
                  subtitle:
                      'Double beef, cheddar, grilled onions, house sauce.',
                  priceText: '₦5,000.00',
                  // replace with your asset
                  imageAsset: 'assets/demo/food_1.jpg',
                ),
                _MenuRow(
                  scale: s,
                  title: 'Spicy Katsu Burger',
                  subtitle: 'Crispy chicken, slaw, sriracha mayo.',
                  priceText: '₦5,000.00',
                  imageAsset: 'assets/demo/food_2.jpg',
                ),
                _MenuRow(
                  scale: s,
                  title: 'Chicken & Chips',
                  subtitle: 'Grilled or fried chicken with fries.',
                  priceText: '₦7,500.00',
                  imageAsset: 'assets/demo/food_3.jpg',
                ),
                _MenuRow(
                  scale: s,
                  title: 'Wings & Fries',
                  subtitle: 'Crispy wings in BBQ or chili sauce, with fries.',
                  priceText: '₦6,000.00',
                  imageAsset: 'assets/demo/food_4.jpg',
                ),
                _MenuRow(
                  scale: s,
                  title: 'Miso Salmon Bowl',
                  subtitle:
                      'Char-grilled salmon fillet with miso glaze, sticky rice.',
                  priceText: '₦3,000.00',
                  imageAsset: 'assets/demo/food_5.jpg',
                ),
                SizedBox(height: 110 * s), // space for floating cart
              ]),
            ),
          ],
        ),
      ),

      // Floating “View cart” (UI only)
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(16 * s, 0, 16 * s, 10 * s),
          child: _CartBar(
            count: 2,
            totalText: '₦10,000.00',
            onTap: () {},
            scale: s,
          ),
        ),
      ),
    );
  }
}

class _HeaderRow extends StatelessWidget {
  final double scale;
  const _HeaderRow({required this.scale});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12 * scale),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            splashRadius: 22 * scale,
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
          ),
          CircleAvatar(
            radius: 14 * scale,
            backgroundColor: const Color(0xFFFFEAD9),
            child: Image.asset(
              'assets/demo/logo_round.png',
              width: 18 * scale,
              height: 18 * scale,
            ),
          ),
          SizedBox(width: 8 * scale),
          Expanded(
            child: Text(
              'Five Guys',
              style: sat(18 * scale, w: FontWeight.w700),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(
            onPressed: () {},
            splashRadius: 20 * scale,
            icon: const Icon(Icons.favorite_border_rounded),
          ),
          IconButton(
            onPressed: () {},
            splashRadius: 20 * scale,
            icon: const Icon(Icons.more_vert_rounded),
          ),
        ],
      ),
    );
  }
}

class _SearchTabsCard extends StatelessWidget {
  final double scale;
  const _SearchTabsCard({required this.scale});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white, // pinned card on white
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // search card
          Padding(
            padding: EdgeInsets.fromLTRB(16 * scale, 12 * scale, 16 * scale, 0),
            child: Container(
              height: 40 * scale,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12 * scale),
                border: Border.all(color: const Color(0xFFEAEAEA)),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x14000000),
                    blurRadius: 10,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              padding: EdgeInsets.symmetric(horizontal: 14 * scale),
              child: Row(
                children: [
                  const Icon(Icons.search_rounded, color: Color(0xFF6E6E6E)),
                  SizedBox(width: 8 * scale),
                  Expanded(
                    child: Text(
                      'Search restaurants or drinks',
                      style: sat(14 * scale, w: FontWeight.w400, c: kSub),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // gap
          SizedBox(height: 12 * scale),

          // tabs row
          SizedBox(
            height: 42 * scale,
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 16 * scale),
              scrollDirection: Axis.horizontal,
              children: [
                _TabChip(label: 'All', active: true, s: scale),
                _TabChip(label: 'Menu', s: scale),
                _TabChip(label: 'Chips', s: scale),
                _TabChip(label: 'Protein', s: scale),
                _TabChip(label: 'Sides', s: scale),
                _TabChip(label: 'Drinks', s: scale),
                SizedBox(width: 8 * scale),
              ],
            ),
          ),

          // tidy bottom padding to visually separate from list
          SizedBox(height: 10 * scale),
          const Divider(height: 1, thickness: 0.5, color: Color(0xFFF0F0F0)),
        ],
      ),
    );
  }
}

class _TabChip extends StatelessWidget {
  final String label;
  final bool active;
  final double s;
  const _TabChip({required this.label, this.active = false, required this.s});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 18 * s),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            label,
            style: sat(
              15 * s,
              w: active ? FontWeight.w500 : FontWeight.w400,
              c: active ? kText : kSub,
            ),
          ),
          SizedBox(height: 6 * s),
          AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            height: 2.5,
            width: active ? 22 * s : 0,
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
        ],
      ),
    );
  }
}

/// Fixed-size pinned header delegate (no rounding errors)
class _FixedHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double height;
  final Widget child;
  const _FixedHeaderDelegate({required this.height, required this.child});

  @override
  double get minExtent => height;
  @override
  double get maxExtent => height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) => child;

  @override
  bool shouldRebuild(covariant _FixedHeaderDelegate oldDelegate) =>
      oldDelegate.height != height || oldDelegate.child != child;
}

/// ───────── List row
class _MenuRow extends StatelessWidget {
  final double scale;
  final String title;
  final String subtitle;
  final String priceText; // already formatted with .00
  final String imageAsset;

  const _MenuRow({
    required this.scale,
    required this.title,
    required this.subtitle,
    required this.priceText,
    required this.imageAsset,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16 * scale,
        12 * scale,
        16 * scale,
        12 * scale,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              imageAsset,
              width: 110 * scale,
              height: 110 * scale,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 110 * scale,
                height: 110 * scale,
                color: const Color(0xFFEDEDED),
              ),
            ),
          ),
          SizedBox(width: 16 * scale),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // title + price
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: sat(16 * scale, w: FontWeight.w600),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: 10 * scale),
                    Text(priceText, style: sat(14 * scale, w: FontWeight.w600)),
                  ],
                ),
                SizedBox(height: 8 * scale),

                Text(
                  subtitle,
                  style: sat(13 * scale, w: FontWeight.w400, c: kSub),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 12 * scale),

                SizedBox(
                  height: 42 * scale,
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: Icon(
                      Icons.add_rounded,
                      size: 20 * scale,
                      color: primaryColor,
                    ),
                    label: Text(
                      'Add',
                      style: sat(
                        15 * scale,
                        w: FontWeight.w500,
                        c: primaryColor,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: primaryColor, width: 1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 18 * scale),
                      foregroundColor: primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// ───────── Floating cart bar
class _CartBar extends StatelessWidget {
  final int count;
  final String totalText;
  final VoidCallback onTap;
  final double scale;

  const _CartBar({
    required this.count,
    required this.totalText,
    required this.onTap,
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: primaryColor,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          height: 56 * scale,
          padding: EdgeInsets.symmetric(horizontal: 16 * scale),
          child: Row(
            children: [
              Text(
                'View cart',
                style: sat(16 * scale, w: FontWeight.w600, c: Colors.white),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '$count',
                  style: sat(14 * scale, w: FontWeight.w700, c: Colors.white),
                ),
              ),
              SizedBox(width: 10 * scale),
              const Icon(Icons.shopping_bag_outlined, color: Colors.white),
              SizedBox(width: 10 * scale),
              Text(
                totalText,
                style: sat(16 * scale, w: FontWeight.w700, c: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
