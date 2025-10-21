import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/foodlify_style.dart';

// ───────────────────────── Profile Page ─────────────────────────

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // You can source these from your user model
  final String _name = 'Daniel Ade';
  final ImageProvider _avatar = const AssetImage(
    'assets/images/demo_avatar.png',
  );
  final int _points = 0;
  final double _rating = 5.0;
  final String _walletRef = 'Referral code | 123456789';
  final String _appVersion =
      'v1.0.0'; // replace with package_info_plus if needed

  double get s => (MediaQuery.of(context).size.width / 390).clamp(0.85, 1.25);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // Top app bar row (back + title)
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(12 * s, 6 * s, 12 * s, 6 * s),
                child: Row(
                  children: [
                    SizedBox(width: 4 * s),
                    Text(
                      'Account',
                      style: sat(18 * s, w: FontWeight.w700, c: kText),
                    ),
                  ],
                ),
              ),
            ),

            // Light divider band
            const SliverToBoxAdapter(child: _Hairline()),

            // Enhanced header (avatar + chips + wallet/ref pill)
            SliverToBoxAdapter(
              child: ProfileHeaderEnhanced(
                name: _name,
                avatar: _avatar,
                points: _points,
                rating: _rating,
                idLabel: _walletRef,
                scale: s,
                onEditAvatar: () {},
                onTapAi: () {},
                onCopied: () {},
              ),
            ),

            // Section: Personal
            _SectionHeader(title: 'Personal', s: s),
            SliverList.list(
              children: [
                RowTileSvg(
                  s: s,
                  svgAsset: 'assets/svgs/user.svg',
                  label: 'Profile Details',
                  onTap: () {},
                ),
                _DividerInset(s: s),
                _RowTile(
                  s: s,
                  icon: Icons.lock_reset_rounded,
                  label: 'Account Security',
                  onTap: () {},
                ),
                _DividerInset(s: s),
                RowTileSvg(
                  s: s,
                  svgAsset: "assets/svgs/location.svg",
                  label: 'Delivery Address',
                  onTap: () {},
                ),
                _DividerInset(s: s),
                RowTileSvg(
                  s: s,
                  svgAsset: "assets/svgs/heart_line.svg",
                  label: 'Favorites',
                  onTap: () {},
                ),
                _DividerInset(s: s),
                RowTileSvg(
                  s: s,
                  svgAsset: "assets/svgs/discount-ticket.svg",
                  label: 'Manage FoodlifyPass',
                  onTap: () {},
                ),
              ],
            ),

            // Section: Services
            _SectionHeader(title: 'Services', s: s),
            SliverList.list(
              children: [
                _RowTile(
                  s: s,
                  icon: Icons.notifications_none_rounded,
                  label: 'Notification',
                  onTap: () {},
                ),
                _DividerInset(s: s),
                RowTileSvg(
                  s: s,
                  svgAsset: "assets/svgs/users.svg",
                  label: 'Referrals',
                  onTap: () {},
                ),
                _DividerInset(s: s),
                _RowTile(
                  s: s,
                  icon: Icons.storefront_outlined,
                  label: 'Become a vendor',
                  onTap: () {},
                ),
                _DividerInset(s: s),
                _RowTile(
                  s: s,
                  icon: Icons.confirmation_number_outlined,
                  label: 'Subscriptions',
                  onTap: () {},
                ),
                _DividerInset(s: s),
                _RowTile(
                  s: s,
                  icon: Icons.account_balance_wallet_outlined,
                  label: 'Add wallet',
                  onTap: () {},
                ),
              ],
            ),

            // Section: Account & Support
            _SectionHeader(title: 'Account & Support', s: s),
            SliverList.list(
              children: [
                _RowTile(
                  s: s,
                  icon: Icons.help_outline_rounded,
                  label: 'Support',
                  onTap: () {},
                ),
                _DividerInset(s: s),
                _RowTile(
                  s: s,
                  icon: Icons.description_outlined,
                  label: 'Legal',
                  onTap: () {},
                ),
              ],
            ),

            // Bottom space + version
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16 * s, 28 * s, 16 * s, 28 * s),
                child: Center(
                  child: Text(_appVersion, style: sat(12 * s, c: kSub)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ──────────────────────── UI building blocks ────────────────────────

class _SectionHeader extends StatelessWidget {
  final String title;
  final double s;
  const _SectionHeader({required this.title, required this.s});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.fromLTRB(16 * s, 12 * s, 16 * s, 12 * s),
        color: const Color(0xFFF6F6F8),
        child: Text(
          title,
          style: sat(16 * s, w: FontWeight.w700, c: kText),
        ),
      ),
    );
  }
}

class _RowTile extends StatelessWidget {
  final double s;
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _RowTile({
    required this.s,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.fromLTRB(16 * s, 14 * s, 12 * s, 14 * s),
        child: Row(
          children: [
            Icon(icon, size: 22 * s, color: kSub),
            SizedBox(width: 14 * s),
            Expanded(
              child: Text(label, style: sat(15 * s, c: kText)),
            ),
            const Icon(Icons.chevron_right_rounded, color: kSub),
          ],
        ),
      ),
    );
  }
}

class RowTileSvg extends StatelessWidget {
  final double s;
  final String svgAsset; // e.g. 'assets/svgs/profile.svg'
  final String label;
  final VoidCallback onTap;

  /// Optional tweaks
  final double svgSize; // default ~22
  final Color svgColor; // defaults to kSub
  final Widget? trailing; // defaults to chevron

  const RowTileSvg({
    super.key,
    required this.s,
    required this.svgAsset,
    required this.label,
    required this.onTap,
    this.svgSize = 22,
    this.svgColor = kSub,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.fromLTRB(16 * s, 14 * s, 12 * s, 14 * s),
        child: Row(
          children: [
            // SVG leading icon
            SvgPicture.asset(
              svgAsset,
              width: svgSize * s,
              height: svgSize * s,
              colorFilter: ColorFilter.mode(svgColor, BlendMode.srcIn),
            ),
            SizedBox(width: 14 * s),
            // Label
            Expanded(
              child: Text(label, style: sat(15 * s, c: kText)),
            ),
            // Trailing (chevron by default)
            trailing ?? const Icon(Icons.chevron_right_rounded, color: kSub),
          ],
        ),
      ),
    );
  }
}

class _DividerInset extends StatelessWidget {
  final double s;
  const _DividerInset({required this.s});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 52 * s),
      child: const Divider(height: 1, color: Color(0xFFEDEDF0)),
    );
  }
}

class _Hairline extends StatelessWidget {
  const _Hairline();
  @override
  Widget build(BuildContext context) =>
      Container(height: 8, color: const Color(0xFFF6F6F8));
}

// ───────────────── Enhanced Profile Header (reusable) ─────────────────

class ProfileHeaderEnhanced extends StatelessWidget {
  final String name;
  final ImageProvider avatar;
  final int points;
  final double rating;
  final String idLabel;
  final VoidCallback? onEditAvatar;
  final VoidCallback? onTapAi;
  final VoidCallback? onCopied;
  final double scale;

  const ProfileHeaderEnhanced({
    super.key,
    required this.name,
    required this.avatar,
    required this.points,
    required this.rating,
    required this.idLabel,
    this.onEditAvatar,
    this.onTapAi,
    this.onCopied,
    this.scale = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    return Container(
      color: const Color(0xFFFEF8F2),
      padding: EdgeInsets.fromLTRB(16 * s, 24 * s, 16 * s, 22 * s),
      child: Column(
        children: [
          SizedBox(
            height: 90 * s,
            width: 112 * s,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16 * s),
                    child: Image(image: avatar, fit: BoxFit.cover),
                  ),
                ),
                Positioned(
                  right: -2 * s,
                  bottom: -2 * s,
                  child: _TinyRoundChip(
                    size: 28 * s,
                    bg: Colors.white,
                    border: Border.all(color: const Color(0x14000000)),
                    child: InkWell(
                      onTap: onEditAvatar,
                      customBorder: const CircleBorder(),
                      child: Container(
                        width: 28 * s,
                        height: 28 * s,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: primaryColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.camera_alt_rounded,
                          size: 14 * s,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: -10 * s,
                  top: 18 * s,
                  child: _TinyRoundChip(
                    size: 28 * s,
                    bg: Colors.white,
                    border: Border.all(color: const Color(0x14000000)),
                    child: InkWell(
                      onTap: onTapAi,
                      customBorder: const CircleBorder(),
                      child: Container(
                        width: 28 * s,
                        height: 28 * s,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEEFE4),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.smart_toy_rounded,
                          size: 16 * s,
                          color: primaryColor,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 14 * s),
          Text(
            name,
            textAlign: TextAlign.center,
            style: sat(18 * s, w: FontWeight.w700, c: kText),
          ),
          SizedBox(height: 10 * s),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.center,
          //   children: [
          //     _BadgePill(
          //       s: s,
          //       bg: Colors.white,
          //       border: Border.all(color: const Color(0x11000000)),
          //       iconBg: const Color(0xFFFFF3C7),
          //       iconColor: const Color(0xFFF4B400),
          //       icon: Icons.replay_rounded,
          //       label: '$points',
          //     ),
          //     SizedBox(width: 10 * s),
          //     _BadgePill(
          //       s: s,
          //       bg: const Color(0xFFFFE4D7),
          //       iconBg: Colors.transparent,
          //       iconColor: Colors.white,
          //       icon: Icons.star_rounded,
          //       label: rating.toStringAsFixed(1),
          //       labelStyle: TextStyle(
          //         fontFamily: kFontFamily,
          //         fontWeight: FontWeight.w700,
          //         fontSize: 13 * s,
          //         color: Colors.white,
          //       ),
          //     ),
          //   ],
          // ),
          // SizedBox(height: 16 * s),
          _IdCopyPill(
            s: s,
            text: idLabel,
            onCopy: () async {
              await Clipboard.setData(ClipboardData(text: idLabel));
              onCopied?.call();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Copied',
                      style: sat(13 * s, c: Colors.white),
                    ),
                    duration: const Duration(milliseconds: 900),
                    behavior: SnackBarBehavior.floating,
                    backgroundColor: Colors.black87,
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}

// ───────── helpers for header ─────────

class _TinyRoundChip extends StatelessWidget {
  final double size;
  final Widget child;
  final Color bg;
  final BoxBorder? border;
  const _TinyRoundChip({
    required this.size,
    required this.child,
    required this.bg,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bg,
        shape: BoxShape.circle,
        border: border,
        boxShadow: const [
          BoxShadow(
            color: Color(0x15000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _BadgePill extends StatelessWidget {
  final double s;
  final Color bg;
  final BoxBorder? border;
  final Color iconBg;
  final Color iconColor;
  final IconData icon;
  final String label;
  final TextStyle? labelStyle;
  const _BadgePill({
    required this.s,
    required this.bg,
    required this.iconBg,
    required this.iconColor,
    required this.icon,
    required this.label,
    this.border,
    this.labelStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36 * s,
      padding: EdgeInsets.symmetric(horizontal: 12 * s),
      decoration: BoxDecoration(
        color: bg,
        border: border,
        borderRadius: BorderRadius.circular(18 * s),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (iconBg != Colors.transparent)
            Container(
              width: 22 * s,
              height: 22 * s,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
              child: Icon(icon, size: 14 * s, color: iconColor),
            )
          else
            Icon(icon, size: 18 * s, color: iconColor),
          SizedBox(width: 8 * s),
          Text(
            label,
            style:
                labelStyle ??
                TextStyle(
                  fontFamily: kFontFamily,
                  fontWeight: FontWeight.w700,
                  fontSize: 13 * s,
                  color: kText,
                ),
          ),
        ],
      ),
    );
  }
}

class _IdCopyPill extends StatelessWidget {
  final double s;
  final String text;
  final VoidCallback onCopy;
  const _IdCopyPill({
    required this.s,
    required this.text,
    required this.onCopy,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: blackColor,
      borderRadius: BorderRadius.circular(24 * s),
      child: InkWell(
        onTap: onCopy,
        borderRadius: BorderRadius.circular(24 * s),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16 * s, vertical: 8 * s),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                text,
                style: TextStyle(
                  fontFamily: kFontFamily,
                  fontWeight: FontWeight.w600,
                  fontSize: 13 * s,
                  color: Colors.white,
                ),
              ),
              SizedBox(width: 8 * s),
              const Icon(Icons.copy_rounded, size: 16, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
