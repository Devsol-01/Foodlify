import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:foodlify/core/constants/colors.dart';
import '../../../../products/presentation/pages/vendors/vendor_without_page.dart';
import 'widgets/store_header_compact.dart';
import 'widgets/store_search_filter.dart' show StoreFilterBar;

// ───────── Models (swap with your real data later)
class CategoryItem {
  final String label;
  final String svg;
  final Color bg;
  const CategoryItem(this.label, this.svg, this.bg);
}

class ShopItem {
  final String name;
  final String logo; // png/jpg/svg
  final String etaText;
  const ShopItem(this.name, this.logo, this.etaText);
}

class ProductCardData {
  final String title;
  final String img;
  final String subtitle;
  const ProductCardData(this.title, this.img, this.subtitle);
}

class StorePage extends StatefulWidget {
  const StorePage({super.key});
  @override
  State<StorePage> createState() => _StorePageState();
}

class _StorePageState extends State<StorePage> {
  // --- demo data ---
  final _cats = const <CategoryItem>[
    CategoryItem('Chinese', 'assets/icons/chinese.svg', Color(0xFFFFEFEA)),
    CategoryItem('Grocery', 'assets/icons/grocery.svg', Color(0xFFE9F7EF)),
    CategoryItem(
      'Convenience',
      'assets/icons/convenience.svg',
      Color(0xFFEFF2FF),
    ),
    CategoryItem('Alcohol', 'assets/icons/alcohol.svg', Color(0xFFFFF3E6)),
    CategoryItem('Gifts', 'assets/icons/gift.svg', Color(0xFFEFFAF7)),
  ];

  final _shops = const <ShopItem>[
    ShopItem('Woolworths', 'assets/shops/woolworths.png', '14 min'),
    ShopItem('Uber Eats Market', 'assets/shops/u_market.png', '10 min'),
    ShopItem('Spar', 'assets/shops/spar.png', '12 min'),
    ShopItem('Bar Keeper', 'assets/shops/barkeep.png', '10 min'),
    ShopItem('OK Mini', 'assets/shops/ok.png', '57 min'),
  ];

  final _saveBig = const <ProductCardData>[
    ProductCardData(
      'Uber Eats Market, Cape Town',
      'assets/banners/sale1.png',
      'R13 Delivery Fee • 10 min',
    ),
    ProductCardData(
      'OK Minimark, Parklands',
      'assets/banners/sale2.png',
      'R22 Delivery Fee • 12 min',
    ),
  ];

  final _popular = const <ProductCardData>[
    ProductCardData(
      'Bar Keeper',
      'assets/banners/pop1.png',
      'Beer • Wine • Spirits',
    ),
    ProductCardData(
      'Spar Express',
      'assets/banners/pop2.png',
      'Groceries • Express',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final s = MediaQuery.of(context).size.width / 390.0;

    return Scaffold(
      backgroundColor: kBG,
      body: Column(
        children: [
          Container(height: 50, color: whiteColor),
          // ───────── Header row (Row, fills width)
          StoreHeaderCompact(
            title: 'Store',
            bellSvgAsset: 'assets/icons/bell.svg',
            bagSvgAsset: 'assets/icons/bag_header.svg',
            bellCount: 3,
            cartCount: 2,
            onTapBell: () {},
            onTapCart: () {},
          ),

          SizedBox(height: 12 * s),

          // ───────── Full-width Search (no filter chips)
          StoreFilterBar(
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

          SizedBox(height: 14 * s),

          // ───────── Scrollable content
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Categories (horizontal)
                  SizedBox(
                    height: 80 * s,
                    child: ListView.separated(
                      padding: EdgeInsets.symmetric(horizontal: 12 * s),
                      scrollDirection: Axis.horizontal,
                      itemCount: _cats.length,
                      separatorBuilder: (_, __) => SizedBox(width: 10 * s),
                      itemBuilder: (_, i) =>
                          _CategoryPill(item: _cats[i], scale: s),
                    ),
                  ),

                  SizedBox(height: 16 * s),

                  // Shops near you
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16 * s),
                    child: Text(
                      'Shops near you',
                      style: sat(16 * s, w: FontWeight.w700),
                    ),
                  ),
                  SizedBox(height: 10 * s),

                  SizedBox(
                    height: 102 * s,
                    child: ListView.separated(
                      padding: EdgeInsets.symmetric(horizontal: 12 * s),
                      scrollDirection: Axis.horizontal,
                      itemCount: _shops.length,
                      separatorBuilder: (_, __) => SizedBox(width: 14 * s),
                      itemBuilder: (_, i) =>
                          _ShopDot(item: _shops[i], scale: s),
                    ),
                  ),

                  SizedBox(height: 18 * s),

                  // Save big
                  _SectionHeaderRow(title: 'Save big on groceries', scale: s),
                  SizedBox(
                    height: 140 * s,
                    child: ListView.separated(
                      padding: EdgeInsets.symmetric(horizontal: 16 * s),
                      scrollDirection: Axis.horizontal,
                      itemCount: _saveBig.length,
                      separatorBuilder: (_, __) => SizedBox(width: 12 * s),
                      itemBuilder: (_, i) =>
                          _BannerCard(data: _saveBig[i], scale: s),
                    ),
                  ),

                  SizedBox(height: 18 * s),

                  // Popular
                  _SectionHeaderRow(title: 'Popular near you', scale: s),
                  SizedBox(
                    height: 190 * s,
                    child: ListView.separated(
                      padding: EdgeInsets.symmetric(horizontal: 16 * s),
                      scrollDirection: Axis.horizontal,
                      itemCount: _popular.length,
                      separatorBuilder: (_, __) => SizedBox(width: 12 * s),
                      itemBuilder: (_, i) =>
                          _BannerCard(data: _popular[i], scale: s),
                    ),
                  ),

                  SizedBox(height: 24 * s),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// ───────────────── widgets ─────────────────

class _CategoryPill extends StatelessWidget {
  final CategoryItem item;
  final double scale;
  const _CategoryPill({required this.item, required this.scale});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 92 * scale,
      padding: EdgeInsets.symmetric(
        horizontal: 10 * scale,
        vertical: 10 * scale,
      ),
      decoration: BoxDecoration(
        color: item.bg,
        borderRadius: BorderRadius.circular(16 * scale),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(item.svg, width: 28 * scale, height: 28 * scale),
          SizedBox(height: 8 * scale),
          Text(
            item.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: sat(12 * scale, w: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _ShopDot extends StatelessWidget {
  final ShopItem item;
  final double scale;
  const _ShopDot({required this.item, required this.scale});

  @override
  Widget build(BuildContext context) {
    final isSvg = item.logo.toLowerCase().endsWith('.svg');
    final avatar = isSvg
        ? ClipOval(
            child: SvgPicture.asset(
              item.logo,
              width: 56 * scale,
              height: 56 * scale,
              fit: BoxFit.cover,
            ),
          )
        : CircleAvatar(
            radius: 28 * scale,
            backgroundImage: AssetImage(item.logo),
            backgroundColor: Colors.white,
          );

    return SizedBox(
      width: 86 * scale,
      child: Column(
        children: [
          avatar,
          SizedBox(height: 6 * scale),
          Text(
            item.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: sat(12 * scale, w: FontWeight.w600),
          ),
          Text(item.etaText, style: sat(11 * scale, c: kSub)),
        ],
      ),
    );
  }
}

class _SectionHeaderRow extends StatelessWidget {
  final String title;
  final double scale;
  const _SectionHeaderRow({required this.title, required this.scale});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16 * scale, 0, 16 * scale, 10 * scale),
      child: Row(
        children: [
          Text(title, style: sat(16 * scale, w: FontWeight.w700)),
          const Spacer(),
          InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {},
            child: Padding(
              padding: EdgeInsets.all(6 * scale),
              child: const Text(
                "See More",
                style: TextStyle(
                  fontSize: 13,
                  fontFamily: kFontFamily,
                  color: primaryColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BannerCard extends StatelessWidget {
  final ProductCardData data;
  final double scale;

  const _BannerCard({required this.data, required this.scale});

  @override
  Widget build(BuildContext context) {
    // Make sure this is <= the ListView's height (you use 190 * scale there)
    final double cardHeight = 180 * scale;

    return SizedBox(
      width: 220 * scale,
      height: cardHeight,
      child: GestureDetector(
        onTap: () {
          // Assuming VendorPage is a widget for the new screen.
          // You will need to import the file where VendorPage is defined.
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const VendorPage()),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16 * scale),
            boxShadow: const [
              BoxShadow(
                color: Color(0x11000000),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Flexible image so total height never overflows
              Expanded(
                child: Image.asset(
                  data.img,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      Container(color: const Color(0xFFEFEFEF)),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  12 * scale,
                  8 * scale,
                  12 * scale,
                  10 * scale,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: sat(14 * scale, w: FontWeight.w700),
                    ),
                    SizedBox(height: 4 * scale),
                    Text(
                      data.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: sat(12 * scale, c: kSub),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
