import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:foodlify/core/constants/colors.dart'; // primaryColor, kText, kSub, whiteColor, sat()
import 'package:foodlify/core/constants/foodlify_style.dart'; // kFontFamily
import 'package:foodlify/features/orders/presentation/pages/cart/parts/order_review_sheet.dart';
import 'package:foodlify/features/orders/presentation/pages/cart/parts/order_widget.dart'; // OrderHeaderCompact

/// ─────────────────────────────────────────────────────────────────────────────
/// Orders Page (UI-only)
/// ─────────────────────────────────────────────────────────────────────────────
class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  int _tab = 0; // 0=Cart, 1=Ongoing, 2=Completed

  // Demo data — now includes fields required by the sheet.
  final List<_OrderCardData> _cartOrders = [
    _OrderCardData(
      // Card (vendor block)
      vendor: 'Crisp',
      logoAsset: 'assets/demo/vendor_crisp.png',
      itemsText: '2 item',
      totalText: '₦17,500.00',
      address: 'Delivery to Kofo Abayomi, Victoria Island',
      // Sheet (line item)
      title: 'Chicken & Chips',
      subtitle: 'Grilled/fried chicken, crispy fries',
      imageAsset: 'assets/demo/food_3.jpg',
      priceText: '₦8,750.00',
      qty: 2,
      usedPack: false,
      subtotalText: '₦17,500.00',
    ),
    _OrderCardData(
      vendor: 'Five Guys',
      logoAsset: 'assets/demo/vendor_fiveguys.png',
      itemsText: '1 item',
      totalText: '₦5,000.00',
      address: 'Delivery to Kofo Abayomi, Victoria Island',
      title: 'Tokio Smash Burger',
      subtitle: 'Double beef, cheddar, grilled onions, house sauce',
      imageAsset: 'assets/demo/food_1.jpg',
      priceText: '₦5,000.00',
      qty: 1,
      usedPack: false,
      subtotalText: '₦5,000.00',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final s = MediaQuery.of(context).size.width / 390.0;
    final hasCart = _cartOrders.isNotEmpty;

    return Scaffold(
      backgroundColor: whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            // ─── Header
            OrderHeaderCompact(
              title: 'Orders',
              scale: s,
              cartItemCount: _cartOrders.length, // drives the switch
              onClearCart: () => setState(() => _cartOrders.clear()),

              // Used only when cartItemCount == 0
              bellCount: 3,
              couponCount: 2,
              bellSvgAsset: 'assets/icons/bell.svg',
              couponSvgAsset: 'assets/icons/coupon.svg',
              bellColor: primaryColor, // optional
              couponColor: const Color(0xFFF6A704), // optional
              onTapBell: () {},
              onTapCoupon: () {},
            ),
            // divider
            const _Hairline(),

            // ─── Tabs
            Padding(
              padding: EdgeInsets.fromLTRB(16 * s, 12 * s, 16 * s, 10 * s),
              child: Row(
                children: [
                  _TabPill(
                    label: 'Cart',
                    active: _tab == 0,
                    onTap: () => setState(() => _tab = 0),
                    s: s,
                  ),
                  SizedBox(width: 10 * s),
                  _TabPill(
                    label: 'Ongoing',
                    active: _tab == 1,
                    onTap: () => setState(() => _tab = 1),
                    s: s,
                  ),
                  SizedBox(width: 10 * s),
                  _TabPill(
                    label: 'Completed',
                    active: _tab == 2,
                    onTap: () => setState(() => _tab = 2),
                    s: s,
                  ),
                  const Spacer(),
                ],
              ),
            ),

            // ─── Content
            Expanded(
              child: IndexedStack(
                index: _tab,
                children: [
                  // CART
                  _CartTab(
                    orders: _cartOrders,
                    onCancel: (i) {},
                    onCheckout: (i) {},
                    scale: s,
                  ),

                  // ONGOING (empty demo)
                  _EmptyTab(
                    title: 'No ongoing orders',
                    cta: 'Order now',
                    onTap: () {},
                    scale: s,
                  ),

                  // COMPLETED (empty demo)
                  _EmptyTab(
                    title: 'You have no completed orders',
                    cta: 'Order now',
                    onTap: () {},
                    scale: s,
                  ),
                ],
              ),
            ),

            // ─── Sticky page CTA (visible only on Cart & has items)
            if (_tab == 0 && hasCart)
              SafeArea(
                top: false,
                child: Padding(
                  padding: EdgeInsets.fromLTRB(16 * s, 0, 16 * s, 14 * s),
                  child: SizedBox(
                    height: 56 * s,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: !hasCart
                          ? null
                          : () async {
                              final idx = 0; // open first line for demo
                              final line = _cartOrders[idx];

                              final res = await showOrderReviewSheet<ORSResult>(
                                context,
                                item: line.toORSItem(
                                  extras:
                                      const [], // map your own extras if any
                                ),
                                subtotalText: line.subtotalText,
                                onDelete: () {
                                  setState(() => _cartOrders.removeAt(idx));
                                  Navigator.pop(context);
                                },
                                onEditExtras: () {},
                                onAddMore: () {},
                              );

                              if (!mounted || res == null) return;

                              // If you keep numeric totals, recompute here then format `.00`.
                              // For now we keep subtotalText as-is.
                              final updated = line.copyWith(
                                qty: res.qty,
                                usedPack: res.usedPack,
                                // subtotalText: newFormatted,
                              );

                              setState(() {
                                _cartOrders[idx] =
                                    updated; // replace, don't mutate
                              });
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        textStyle: TextStyle(
                          fontFamily: kFontFamily,
                          fontSize: 16 * s,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      child: const Text('Checkout'),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// ─────────────────────────────────────────────────────────────────────────────
/// Tabs
/// ─────────────────────────────────────────────────────────────────────────────
class _TabPill extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  final double s;
  const _TabPill({
    required this.label,
    required this.active,
    required this.onTap,
    required this.s,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16 * s, vertical: 10 * s),
        decoration: BoxDecoration(
          color: active ? Colors.black : const Color(0xFFF4F4F6),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: sat(
            14 * s,
            w: FontWeight.w600,
            c: active ? Colors.white : kText,
          ),
        ),
      ),
    );
  }
}

/// ─────────────────────────────────────────────────────────────────────────────
/// Cart tab (list of order cards)
/// ─────────────────────────────────────────────────────────────────────────────
class _CartTab extends StatelessWidget {
  final List<_OrderCardData> orders;
  final void Function(int index) onCancel;
  final void Function(int index) onCheckout;
  final double scale;

  const _CartTab({
    required this.orders,
    required this.onCancel,
    required this.onCheckout,
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    if (orders.isEmpty) {
      return _EmptyTab(
        title: 'Your cart is empty',
        cta: 'Order now',
        onTap: () {},
        scale: s,
      );
    }

    return ListView.separated(
      padding: EdgeInsets.fromLTRB(16 * s, 6 * s, 16 * s, 120 * s),
      itemCount: orders.length,
      separatorBuilder: (_, __) => SizedBox(height: 12 * s),
      itemBuilder: (_, i) => _OrderCard(
        data: orders[i],
        onCancel: () => onCancel(i),
        onCheckout: () => onCheckout(i),
        s: s,
      ),
    );
  }
}

/// ─────────────────────────────────────────────────────────────────────────────
/// Card model (now also holds sheet fields) + mapper + copyWith
/// ─────────────────────────────────────────────────────────────────────────────
class _OrderCardData {
  // Vendor card fields
  final String vendor;
  final String logoAsset;
  final String itemsText;
  final String totalText;
  final String address;

  // Order Review Sheet fields
  final String title; // line title
  final String subtitle; // line subtitle
  final String imageAsset; // line image
  final String priceText; // unit price (formatted)
  final int qty;
  final bool usedPack;
  final String subtotalText; // formatted subtotal

  const _OrderCardData({
    // vendor card
    required this.vendor,
    required this.logoAsset,
    required this.itemsText,
    required this.totalText,
    required this.address,
    // sheet
    required this.title,
    required this.subtitle,
    required this.imageAsset,
    required this.priceText,
    required this.qty,
    required this.usedPack,
    required this.subtotalText,
  });

  _OrderCardData copyWith({
    String? vendor,
    String? logoAsset,
    String? itemsText,
    String? totalText,
    String? address,
    String? title,
    String? subtitle,
    String? imageAsset,
    String? priceText,
    int? qty,
    bool? usedPack,
    String? subtotalText,
  }) {
    return _OrderCardData(
      vendor: vendor ?? this.vendor,
      logoAsset: logoAsset ?? this.logoAsset,
      itemsText: itemsText ?? this.itemsText,
      totalText: totalText ?? this.totalText,
      address: address ?? this.address,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      imageAsset: imageAsset ?? this.imageAsset,
      priceText: priceText ?? this.priceText,
      qty: qty ?? this.qty,
      usedPack: usedPack ?? this.usedPack,
      subtotalText: subtotalText ?? this.subtotalText,
    );
  }
}

// Map to the sheet item the moment you need it.
extension OrderCardDataX on _OrderCardData {
  ORSItem toORSItem({List<ORSExtra> extras = const []}) {
    return ORSItem(
      title: title,
      subtitle: subtitle,
      priceText: priceText,
      imageAsset: imageAsset,
      qty: qty,
      extras: extras,
    );
  }
}

/// ─────────────────────────────────────────────────────────────────────────────
/// Each order card
/// ─────────────────────────────────────────────────────────────────────────────
class _OrderCard extends StatelessWidget {
  final _OrderCardData data;
  final VoidCallback onCancel;
  final VoidCallback onCheckout;
  final double s;

  const _OrderCard({
    required this.data,
    required this.onCancel,
    required this.onCheckout,
    required this.s,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEDEDED)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F000000),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      padding: EdgeInsets.all(16 * s),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // top row
          Row(
            children: [
              CircleAvatar(
                radius: 18 * s,
                backgroundColor: const Color(0xFFFFEAD9),
                backgroundImage: AssetImage(data.logoAsset),
              ),
              SizedBox(width: 10 * s),
              Expanded(
                child: Text(
                  data.vendor,
                  style: sat(18 * s, w: FontWeight.w700),
                ),
              ),
            ],
          ),
          SizedBox(height: 8 * s),

          // meta row
          Row(
            children: [
              Text(data.itemsText, style: sat(14 * s, c: kSub)),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8 * s),
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: Color(0xFFD6D6D6),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Text(data.totalText, style: sat(14 * s, c: kSub)),
            ],
          ),

          SizedBox(height: 14 * s),
          const Divider(color: Color(0xFFEDEDED), height: 1),
          SizedBox(height: 12 * s),

          // address
          Text(data.address, style: sat(14 * s, c: kSub)),

          SizedBox(height: 16 * s),

          // actions
          Row(
            children: [
              TextButton(
                onPressed: onCancel,
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFFE53935),
                  textStyle: TextStyle(
                    fontFamily: kFontFamily,
                    fontSize: 16 * s,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                child: const Text('Cancel order'),
              ),
              const Spacer(),
              SizedBox(
                height: 48 * s,
                child: OutlinedButton(
                  onPressed: onCheckout,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: primaryColor, width: 1.2),
                    foregroundColor: primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 18 * s),
                    textStyle: TextStyle(
                      fontFamily: kFontFamily,
                      fontSize: 16 * s,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  child: const Text('Check out'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// ─────────────────────────────────────────────────────────────────────────────
/// Empty states (for Ongoing / Completed)
/// ─────────────────────────────────────────────────────────────────────────────
class _EmptyTab extends StatelessWidget {
  final String title;
  final String cta;
  final VoidCallback onTap;
  final double scale;

  const _EmptyTab({
    required this.title,
    required this.cta,
    required this.onTap,
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.fromLTRB(24 * s, 60 * s, 24 * s, 24 * s),
      child: Column(
        children: [
          // basket illustration
          SvgPicture.asset(
            'assets/svgs/basket.svg',
            width: 160 * s,
            height: 160 * s,
            fit: BoxFit.contain,
          ),
          SizedBox(height: 18 * s),
          Text(
            title,
            textAlign: TextAlign.center,
            style: sat(16 * s, w: FontWeight.w600, c: kSub),
          ),
          SizedBox(height: 28 * s),
          SizedBox(
            height: 50 * s,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                textStyle: TextStyle(
                  fontFamily: kFontFamily,
                  fontSize: 16 * s,
                  fontWeight: FontWeight.w500,
                ),
              ),
              child: Text(cta),
            ),
          ),
        ],
      ),
    );
  }
}

/// Hairline under header.
class _Hairline extends StatelessWidget {
  const _Hairline();

  @override
  Widget build(BuildContext context) =>
      Container(height: 8, color: const Color(0xFFF6F6F8));
}
