import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../core/constants/colors.dart'; // primaryColor, whiteColor, kText, kSub
import '../../../../../core/constants/foodlify_style.dart'; // sat()

// ---------- Display model ----------
class CouponVM {
  final String id;
  final String badge; // "FIRST ORDER"
  final String title; // "₦2,000 OFF"
  final String code; // "WELCOME2000"
  final String description; // "Valid for orders above ₦5,000"
  final String expiryText; // "Exp — 30/09/2025"
  final CouponStatus status;

  const CouponVM({
    required this.id,
    required this.badge,
    required this.title,
    required this.code,
    required this.description,
    required this.expiryText,
    required this.status,
  });
}

enum CouponStatus { available, applied, expired, ineligible }

// ============= Page (self-contained) =============
class PromotionsPage extends StatefulWidget {
  const PromotionsPage({super.key});

  @override
  State<PromotionsPage> createState() => _PromotionsPageState();
}

class _PromotionsPageState extends State<PromotionsPage> {
  bool isLoading = true;
  List<CouponVM> coupons = [];

  @override
  void initState() {
    super.initState();
    _fetchCoupons();
  }

  Future<void> _fetchCoupons() async {
    setState(() => isLoading = true);

    // TODO: Replace with your API call
    await Future.delayed(const Duration(milliseconds: 400));
    coupons = const [
      CouponVM(
        id: "1",
        badge: "FIRST ORDER",
        title: "₦2,000 OFF",
        code: "FINFIRST25",
        description: "Valid for orders above ₦5,000",
        expiryText: "Exp — 30/07/2025",
        status: CouponStatus.available,
      ),
      CouponVM(
        id: "2",
        badge: "FREE DELIVERY",
        title: "₦2,000 OFF",
        code: "FINFIRST25",
        description: "Free delivery voucher. Min basket ₦4,000.",
        expiryText: "Exp — 30/07/2025",
        status: CouponStatus.available,
      ),
      CouponVM(
        id: "3",
        badge: "20% OFF",
        title: "₦2,000 OFF",
        code: "FINFIRST25",
        description: "Get 20% off meals at selected partners.",
        expiryText: "Exp — 30/07/2025",
        status: CouponStatus.available,
      ),
    ];

    if (mounted) setState(() => isLoading = false);
  }

  void _openRedeemSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: whiteColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _RedeemSheet(
        onRedeem: (code) async {
          // TODO: call redeem API
          await _fetchCoupons(); // refresh after redeem
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasData = coupons.isNotEmpty;

    return Scaffold(
      backgroundColor: whiteColor,
      appBar: AppBar(
        title: Text(
          'Promotions',
          style: sat(18, w: FontWeight.w600, c: kText),
        ),
        backgroundColor: whiteColor,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        actions: hasData
            ? [
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: TextButton(
                    onPressed: _openRedeemSheet,
                    style: TextButton.styleFrom(
                      backgroundColor: blackColor,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.confirmation_num_outlined,
                          color: whiteColor,
                          size: 18,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Redeem',
                          style: sat(
                            14,
                            w: FontWeight.w600,
                            c: whiteColor,
                          ), // black text
                        ),
                      ],
                    ),
                  ),
                ),
              ]
            : null,
      ),
      body: isLoading
          ? const _PromoSkeleton()
          : hasData
          ? _ListBody(
              coupons: coupons,
              onApply: (id) async {
                // TODO: apply voucher API
              },
            )
          : _EmptyState(onRedeemTap: _openRedeemSheet),
    );
  }
}

// ============= List state + header =============
class _ListBody extends StatelessWidget {
  final List<CouponVM> coupons;
  final Future<void> Function(String id)? onApply;

  const _ListBody({required this.coupons, this.onApply});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      itemCount: coupons.length + 1,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        if (index == 0) {
          return Padding(
            padding: const EdgeInsets.only(top: 4, bottom: 4),
            child: Text(
              'Available Promotions',
              style: sat(16, w: FontWeight.w700, c: kText),
            ),
          );
        }
        final vm = coupons[index - 1];
        return _CouponCard(vm: vm, onApply: onApply);
      },
    );
  }
}

// ============= Empty state =============
class _EmptyState extends StatelessWidget {
  final VoidCallback onRedeemTap;
  const _EmptyState({required this.onRedeemTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.local_offer_outlined, size: 72, color: kSub),
            const SizedBox(height: 16),
            Text(
              "You currently don’t have any promotions",
              textAlign: TextAlign.center,
              style: sat(16, w: FontWeight.w500, c: kText),
            ),
            const SizedBox(height: 8),
            Text(
              "Have a promo code? Redeem it below.",
              textAlign: TextAlign.center,
              style: sat(14, w: FontWeight.w400, c: kSub),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onRedeemTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: whiteColor,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Redeem a code',
                  style: sat(14, w: FontWeight.w600, c: whiteColor),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============= Redeem bottom sheet =============
class _RedeemSheet extends StatefulWidget {
  final Future<void> Function(String code)? onRedeem;
  const _RedeemSheet({this.onRedeem});

  @override
  State<_RedeemSheet> createState() => _RedeemSheetState();
}

class _RedeemSheetState extends State<_RedeemSheet> {
  final _controller = TextEditingController();
  bool _submitting = false;

  @override
  Widget build(BuildContext context) {
    final viewInsets = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + viewInsets),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: kSub.withOpacity(0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Redeem promo code',
            style: sat(16, w: FontWeight.w600, c: kText),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            textCapitalization: TextCapitalization.characters,
            decoration: InputDecoration(
              hintText: 'ENTER CODE',
              hintStyle: sat(14, w: FontWeight.w500, c: kSub),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: kSub.withOpacity(0.25)),
              ),
              focusedBorder: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
                borderSide: BorderSide(color: primaryColor, width: 1.2),
              ),
            ),
            style: sat(14, w: FontWeight.w600, c: kText),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _submitting || _controller.text.trim().isEmpty
                  ? null
                  : () async {
                      setState(() => _submitting = true);
                      try {
                        await widget.onRedeem?.call(_controller.text.trim());
                        if (mounted) Navigator.pop(context);
                      } finally {
                        if (mounted) setState(() => _submitting = false);
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: whiteColor,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: _submitting
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Text(
                      'Redeem',
                      style: sat(14, w: FontWeight.w700, c: whiteColor),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============= Coupon card (ticket + gutter + vertical text) =============
class _CouponCard extends StatelessWidget {
  final CouponVM vm;
  final Future<void> Function(String id)? onApply;

  const _CouponCard({required this.vm, this.onApply});

  bool get _isDisabled =>
      vm.status == CouponStatus.expired || vm.status == CouponStatus.ineligible;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Row(
          children: [
            // Ticket strip with bites and vertical text
            SizedBox(
              width: 84,
              height: 160,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CustomPaint(
                    painter: _TicketSidePainter(
                      color: primaryColor,
                      notchRadius: 12,
                      bites: 3,
                      cornerRadius: 16,
                      edge: TicketEdge.right, // bites face the white content
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 10, right: 16),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: RotatedBox(
                        quarterTurns: 3, // reads bottom → top (FIRST ORDER)
                        child: Text(
                          vm.badge,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: sat(12, w: FontWeight.w700, c: whiteColor),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // White gutter to separate strip and content
            Container(width: 8, height: 160, color: whiteColor),

            // Right content area
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            vm.title,
                            style: sat(16, w: FontWeight.w700, c: kText),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          vm.expiryText,
                          style: sat(12, w: FontWeight.w500, c: kSub),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      vm.code,
                      style: sat(18, w: FontWeight.w700, c: kText),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      vm.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: sat(13, w: FontWeight.w400, c: kSub),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(width: double.infinity, child: _buildAction()),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAction() {
    switch (vm.status) {
      case CouponStatus.available:
        // OUTLINED: white bg + primary border + primary text
        return OutlinedButton(
          onPressed: _isDisabled ? null : () async => onApply?.call(vm.id),
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: primaryColor, width: 1.4),
            foregroundColor: primaryColor,
            backgroundColor: whiteColor,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            'Apply code',
            style: sat(14, w: FontWeight.w600, c: primaryColor),
          ),
        );

      case CouponStatus.applied:
        // Filled disabled look
        return ElevatedButton(
          onPressed: null,
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor.withOpacity(0.35),
            foregroundColor: whiteColor,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            'Applied',
            style: sat(14, w: FontWeight.w700, c: whiteColor),
          ),
        );

      case CouponStatus.expired:
        return const _DisabledPill(text: 'Expired');

      case CouponStatus.ineligible:
        return const _DisabledPill(text: 'Not eligible');
    }
  }
}

// ============= Disabled pill =============
class _DisabledPill extends StatelessWidget {
  final String text;
  const _DisabledPill({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 11),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kSub.withOpacity(0.35)),
        color: kSub.withOpacity(0.06),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: sat(13, w: FontWeight.w600, c: kSub),
      ),
    );
  }
}

// ============= Loading skeleton =============
class _PromoSkeleton extends StatelessWidget {
  const _PromoSkeleton();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      itemCount: 3,
      itemBuilder: (_, __) => Container(
        height: 160,
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF6F6F6),
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}

// ============= Ticket painter =============
enum TicketEdge { left, right }

class _TicketSidePainter extends CustomPainter {
  final Color color;
  final double notchRadius; // radius of each circular bite
  final int bites; // number of bites along the edge
  final double cornerRadius;
  final TicketEdge edge; // which edge the bites sit on

  _TicketSidePainter({
    required this.color,
    this.notchRadius = 12,
    this.bites = 3,
    this.cornerRadius = 16,
    this.edge = TicketEdge.right,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Orange base with rounded LEFT corners only (outer side)
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final rect = RRect.fromRectAndCorners(
      Rect.fromLTWH(0, 0, size.width, size.height),
      topLeft: Radius.circular(cornerRadius),
      bottomLeft: Radius.circular(cornerRadius),
    );
    canvas.drawRRect(rect, paint);

    // Punch white bites on chosen edge (defaults to RIGHT, facing content)
    final holes = Paint()
      ..color = Colors.white
      ..isAntiAlias = true;
    if (bites <= 0) return;

    final positions = List<double>.generate(
      bites,
      (i) => (i + 1) / (bites + 1),
    );
    for (final p in positions) {
      final cy = size.height * p;
      final cx = edge == TicketEdge.right
          ? size.width
          : 0.0; // explicitly double
      canvas.drawCircle(
        Offset(cx.toDouble(), cy.toDouble()),
        notchRadius.toDouble(),
        holes,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _TicketSidePainter old) {
    return old.color != color ||
        old.notchRadius != notchRadius ||
        old.bites != bites ||
        old.cornerRadius != cornerRadius ||
        old.edge != edge;
  }
}
