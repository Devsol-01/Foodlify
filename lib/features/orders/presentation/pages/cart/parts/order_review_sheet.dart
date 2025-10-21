import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../core/constants/colors.dart';
import '../../../../../../core/constants/foodlify_style.dart';

// NOTE: This file relies on your app’s design tokens:
// - primaryColor, kText, kSub, whiteColor
// - kFontFamily, sat(double, {FontWeight w, Color c})
// Make sure the file that defines those is imported by the screens that CALL
// showOrderReviewSheet(...). We do not re-declare them here to avoid duplicates.

/// Public models you can use in your screens
class ORSItem {
  final String title;
  final String subtitle;
  final String priceText; // already formatted with .00 (e.g., "₦5,000.00")
  final String imageAsset; // your asset path (or tweak to support network)
  final int qty;
  final List<ORSExtra> extras;

  ORSItem({
    required this.title,
    required this.subtitle,
    required this.priceText,
    required this.imageAsset,
    required this.qty,
    required this.extras,
  });

  ORSItem copyWith({int? qty, List<ORSExtra>? extras}) => ORSItem(
    title: title,
    subtitle: subtitle,
    priceText: priceText,
    imageAsset: imageAsset,
    qty: qty ?? this.qty,
    extras: extras ?? this.extras,
  );
}

class ORSExtra {
  final String label;
  final String priceText;

  ORSExtra({required this.label, required this.priceText});
}

class ORSResult {
  final int qty;
  final bool usedPack;

  ORSResult({required this.qty, required this.usedPack});
}

/// Reusable bottom sheet. Call from anywhere.
/// Returns ORSResult on “Save”, or null on dismiss.
Future<T?> showOrderReviewSheet<T>(
  BuildContext context, {
  required ORSItem item,
  required String subtotalText, // already formatted with .00
  VoidCallback? onDelete,
  VoidCallback? onEditExtras,
  VoidCallback? onAddMore,
}) {
  final s = (MediaQuery.of(context).size.width / 390.0).clamp(0.85, 1.25);

  int qty = item.qty;
  bool usedPack = false;

  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (ctx) {
      return SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom,
          ),
          child: StatefulBuilder(
            builder: (ctx, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header
                  Padding(
                    padding: EdgeInsets.fromLTRB(16 * s, 12 * s, 16 * s, 6 * s),
                    child: Row(
                      children: [
                        Text('Orders', style: sat(18 * s, w: FontWeight.w700)),
                        const Spacer(),
                        _IconBadgeButton(
                          s: s,
                          onTap: onDelete,
                          icon: Icons.delete_outline_rounded,
                          tint: primaryColor,
                          bg: const Color(0xFFFFE6D7),
                        ),
                        SizedBox(width: 8 * s),
                        _IconBadgeButton(
                          s: s,
                          onTap: () => Navigator.pop(ctx),
                          icon: Icons.close_rounded,
                        ),
                      ],
                    ),
                  ),

                  // Item row
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16 * s),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            item.imageAsset,
                            width: 104 * s,
                            height: 96 * s,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              width: 104 * s,
                              height: 96 * s,
                              color: const Color(0xFFEDEDED),
                            ),
                          ),
                        ),
                        SizedBox(width: 12 * s),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                style: sat(
                                  15 * s,
                                  w: FontWeight.w600,
                                  c: kText,
                                ),
                              ),
                              SizedBox(height: 6 * s),
                              Text(
                                item.subtitle,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: sat(12.5 * s, c: kSub),
                              ),
                              SizedBox(height: 8 * s),
                              Text(
                                item.priceText,
                                style: sat(
                                  13.5 * s,
                                  w: FontWeight.w600,
                                  c: kText,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 12 * s),
                        _QtyPill(
                          s: s,
                          qty: qty,
                          onMinus: () =>
                              setState(() => qty = qty > 1 ? qty - 1 : 1),
                          onPlus: () => setState(() => qty += 1),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 12 * s),

                  // Extras card
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16 * s),
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F8F8),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          for (int i = 0; i < item.extras.length; i++) ...[
                            if (i == 0)
                              _ListPad(s: s)
                            else
                              const Divider(
                                height: 1,
                                color: Color(0xFFEAEAEA),
                              ),
                            _KVRow(
                              s: s,
                              left: item.extras[i].label,
                              right: item.extras[i].priceText,
                            ),
                          ],
                          _ListPad(s: s),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 10 * s),

                  // Edit extras + Add more
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16 * s),
                    child: Row(
                      children: [
                        _DarkPillButton(
                          s: s,
                          label: 'Edit extras',
                          onTap: onEditExtras,
                        ),
                        const Spacer(),
                        _LightAddPill(
                          s: s,
                          label: 'Add more items',
                          onTap: onAddMore,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 14 * s),

                  // Gift, Group order, Foodlify Pack
                  _NavRow(
                    s: s,
                    icon: Icons.card_giftcard_rounded,
                    label: 'Gift for John',
                    onTap: () {},
                  ),
                  _Hairline(s: s),
                  _NavRow(
                    s: s,
                    icon: Icons.groups_2_rounded,
                    label: 'Start a group order',
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () {},
                  ),
                  _Hairline(s: s),
                  _NavRow(
                    s: s,
                    icon: Icons.restaurant_menu_rounded,
                    label: 'Use Foodlify Pack',
                    trailing: Switch(
                      value: usedPack,
                      activeColor: primaryColor,
                      onChanged: (v) => setState(() => usedPack = v),
                    ),
                    onTap: () => setState(() => usedPack = !usedPack),
                  ),

                  SizedBox(height: 10 * s),

                  // Subtotal
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16 * s),
                    child: Row(
                      children: [
                        Text(
                          'Subtotal',
                          style: sat(16 * s, w: FontWeight.w700),
                        ),
                        const Spacer(),
                        Text(
                          subtotalText,
                          style: sat(16 * s, w: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 12 * s),

                  // Save
                  SafeArea(
                    top: false,
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(16 * s, 0, 16 * s, 16 * s),
                      child: SizedBox(
                        height: 56 * s,
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop<T>(
                              ctx,
                              ORSResult(qty: qty, usedPack: usedPack) as T,
                            );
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
                          child: const Text('Save'),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      );
    },
  );
}

/// -------------- Private UI helpers --------------
class _IconBadgeButton extends StatelessWidget {
  final double s;
  final VoidCallback? onTap;
  final IconData icon;
  final Color? tint;
  final Color? bg;

  const _IconBadgeButton({
    required this.s,
    required this.onTap,
    required this.icon,
    this.tint,
    this.bg,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: bg ?? const Color(0xFFF5F5F6),
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: SizedBox(
          width: 40 * s,
          height: 40 * s,
          child: Icon(icon, color: tint ?? kText),
        ),
      ),
    );
  }
}

class _QtyPill extends StatelessWidget {
  final double s;
  final int qty;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  const _QtyPill({
    required this.s,
    required this.qty,
    required this.onMinus,
    required this.onPlus,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36 * s,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFFEAEAEA)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _QtyBtn(s: s, icon: Icons.remove_rounded, onTap: onMinus),
          SizedBox(width: 10 * s),
          Text('$qty', style: sat(14 * s, w: FontWeight.w600)),
          SizedBox(width: 10 * s),
          _QtyBtn(s: s, icon: Icons.add_rounded, onTap: onPlus),
        ],
      ),
    );
  }
}

class _QtyBtn extends StatelessWidget {
  final double s;
  final IconData icon;
  final VoidCallback onTap;

  const _QtyBtn({required this.s, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      radius: 22 * s,
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.all(6 * s),
        child: Icon(icon, size: 18 * s, color: primaryColor),
      ),
    );
  }
}

class _KVRow extends StatelessWidget {
  final double s;
  final String left;
  final String right;

  const _KVRow({required this.s, required this.left, required this.right});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(14 * s, 12 * s, 14 * s, 12 * s),
      child: Row(
        children: [
          Expanded(
            child: Text(left, style: sat(14 * s, c: kText)),
          ),
          Text(
            right,
            style: sat(14 * s, w: FontWeight.w600, c: kText),
          ),
        ],
      ),
    );
  }
}

class _ListPad extends StatelessWidget {
  final double s;
  const _ListPad({required this.s});

  @override
  Widget build(BuildContext context) =>
      SizedBox(height: 8 * s, width: double.infinity);
}

class _DarkPillButton extends StatelessWidget {
  final double s;
  final String label;
  final VoidCallback? onTap;
  const _DarkPillButton({required this.s, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF2B2B2B),
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14 * s, vertical: 10 * s),
          child: Text(
            label,
            style: sat(13 * s, w: FontWeight.w600, c: Colors.white),
          ),
        ),
      ),
    );
  }
}

class _LightAddPill extends StatelessWidget {
  final double s;
  final String label;
  final VoidCallback? onTap;
  const _LightAddPill({required this.s, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFF5F5F6),
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14 * s, vertical: 10 * s),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.add_rounded, size: 18 * s, color: kText),
              SizedBox(width: 6 * s),
              Text(
                label,
                style: sat(13 * s, w: FontWeight.w600, c: kText),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavRow extends StatelessWidget {
  final double s;
  final IconData icon;
  final String label;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _NavRow({
    required this.s,
    required this.icon,
    required this.label,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.fromLTRB(16 * s, 14 * s, 16 * s, 14 * s),
          child: Row(
            children: [
              Icon(icon, color: kText),
              SizedBox(width: 12 * s),
              Expanded(
                child: Text(label, style: sat(14.5 * s, c: kText)),
              ),
              trailing ?? const SizedBox(),
            ],
          ),
        ),
      ),
    );
  }
}

class _Hairline extends StatelessWidget {
  final double s;
  const _Hairline({required this.s});

  @override
  Widget build(BuildContext context) =>
      Container(height: 1, color: const Color(0xFFF0F0F0));
}
