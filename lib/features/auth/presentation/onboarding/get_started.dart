import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';

// Make sure these imports point to your actual files
import '../../../../core/constants/colors.dart';
import '../pages/getstarted/get_started_page.dart';

class GetStartedPage extends StatefulWidget {
  const GetStartedPage({super.key});

  @override
  State<GetStartedPage> createState() => _GetStartedPageState();
}

class _GetStartedPageState extends State<GetStartedPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  // -------- Categories --------
  final List<String> labels = const [
    "Foodlify AI",
    "Health Diet",
    "Family",
    "Campus",
    "Kitchen",
    "Delivery",
    "Deal",
    "MarketPlace",
    "Drinks",
    "Office",
    "Deals",
    "Coupon",
    "Groceries",
    "Shopping Mail",
    "Group Order",
    "Hangout",
    "Pharmacies",
    "Foodlify Pass",
  ];

  // LOTTIE (.json) assets
  final Map<String, String> lottiePath = const {
    "Foodlify AI": "assets/icons/ai.json",
    "Office": "assets/icons/office.json",
  };

  // ICON (SVG/PNG/JPG) assets
  final Map<String, String> iconPath = const {
    "Health Diet": "assets/icons/health.svg",
    "Family": "assets/icons/family.svg",
    "Campus": "assets/icons/campus.svg",
    "Kitchen": "assets/icons/kitchen.svg",
    "Delivery": "assets/icons/delivery.png",
    "MarketPlace": "assets/icons/marketplace.svg",
    "Drinks": "assets/icons/drink.png",
    "Deals": "assets/icons/deals.svg",
    "Coupon": "assets/icons/coupon.svg",
    "Groceries": "assets/icons/grocery.svg",
    "Shopping Mail": "assets/icons/mall.svg",
    "Group Order": "assets/icons/group.png",
    "Pharmacies": "assets/svgs/pharmacy.svg",
    "Foodlify Pass": "assets/icons/pass.png",
  };

  // Soft pastel color cycle
  final List<Color> pastels = const [
    Color(0xFFF5EDFD),
    Color(0xFFE6F4EA),
    Color(0xFFFFF4D9),
    Color(0xFFE7F3FF),
    Color(0xFFFDEFEF),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 350),
      vsync: this,
    )..forward();

    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, -0.10),
      end: Offset.zero,
    ).chain(CurveTween(curve: Curves.easeOutCubic)).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Distribute items evenly into N rows and shuffle odd rows for visual variety
  List<List<String>> _splitIntoRows(List<String> items, int rows) {
    final out = List.generate(rows, (_) => <String>[]);
    for (int i = 0; i < items.length; i++) {
      out[i % rows].add(items[i]);
    }
    for (int r = 0; r < out.length; r++) {
      if (r.isOdd && out[r].length > 1) {
        out[r] = [...out[r].sublist(1), out[r].first];
      }
    }
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final rows = _splitIntoRows(labels, 6); // SIX rows

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: DefaultTextStyle.merge(
          style: const TextStyle(fontFamily: 'Aclonica'),
          child: FadeTransition(
            opacity: _fade,
            child: SlideTransition(
              position: _slide,
              child: Column(
                children: [
                  _topBar(),
                  const SizedBox(height: 6),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(rows.length, (i) {
                        final leftToRight = i.isEven;
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: _AutoScrollRow(
                            items: rows[i],
                            iconPath: iconPath,
                            lottiePath: lottiePath,
                            pastels: pastels,
                            leftToRight: leftToRight,
                            // A higher duration means a slower, smoother scroll
                            scrollDuration: Duration(seconds: 25 + i * 5),
                          ),
                        );
                      }),
                    ),
                  ),
                  _bottomCTA(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _topBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset('assets/images/getstarted.png', height: 28),
              const SizedBox(width: 6),
              const Text(
                'FOODLIFY',
                style: TextStyle(
                  color: primaryColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
          TextButton(
            onPressed: () {
              // TODO: Implement guest navigation
            },
            child: const Text(
              'Continue as guest',
              style: TextStyle(
                color: Colors.black,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bottomCTA() {
    final w = MediaQuery.of(context).size.width;
    final btnHeight = w < 360 ? 50.0 : 56.0;
    final fontSize = w < 360 ? 16.0 : 18.0;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: SizedBox(
          width: double.infinity,
          height: btnHeight,
          child: FilledButton(
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const AuthScreen()));
            },
            style: FilledButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              textStyle: TextStyle(
                fontFamily: 'Satoshi',
                fontWeight: FontWeight.w500,
                fontSize: fontSize,
                letterSpacing: 0.2,
              ),
            ),
            child: const Text('Get Started'),
          ),
        ),
      ),
    );
  }
}

/// A highly efficient, auto-scrolling row that uses Flutter's animation engine.
class _AutoScrollRow extends StatefulWidget {
  final List<String> items;
  final Map<String, String> iconPath;
  final Map<String, String> lottiePath;
  final List<Color> pastels;
  final bool leftToRight;
  final Duration scrollDuration;

  const _AutoScrollRow({
    required this.items,
    required this.iconPath,
    required this.lottiePath,
    required this.pastels,
    required this.leftToRight,
    required this.scrollDuration,
  });

  @override
  State<_AutoScrollRow> createState() => _AutoScrollRowState();
}

class _AutoScrollRowState extends State<_AutoScrollRow> {
  final controller = ScrollController();
  late final List<String> loopItems;

  @override
  void initState() {
    super.initState();
    // Duplicate items to create a seamless loop
    loopItems = [...widget.items, ...widget.items];
    WidgetsBinding.instance.addPostFrameCallback((_) => _autoScroll());
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _autoScroll() {
    if (!mounted || !controller.hasClients) return;

    final maxScroll = controller.position.maxScrollExtent;
    final midScroll = maxScroll / 2;

    // **CRITICAL FIX**: Only scroll if there is overflow.
    if (maxScroll <= 0) return;

    // Determine start and end points for the animation
    final double initialScroll;
    final double targetScroll;

    if (widget.leftToRight) {
      initialScroll = 0;
      targetScroll = midScroll;
    } else {
      initialScroll = midScroll;
      targetScroll = 0;
    }

    // Jump to the starting position before animating
    controller.jumpTo(initialScroll);

    // Animate to the target position
    controller
        .animateTo(
          targetScroll,
          duration: widget.scrollDuration,
          curve: Curves.linear,
        )
        .then((_) {
          // When animation completes, restart it.
          if (mounted) {
            _autoScroll();
          }
        });
  }

  @override
  Widget build(BuildContext context) {
    // Responsive metrics
    final w = MediaQuery.of(context).size.width;
    final rowH = w < 360 ? 60.0 : 70.0;
    final txtSize = w < 360 ? 16.0 : 20.0;
    final iconSize = txtSize + 8;
    final padV = w < 360 ? 8.0 : 10.0;
    final padH = w < 360 ? 12.0 : 14.0;
    final chipGap = w < 360 ? 8.0 : 10.0;
    final itemGap = w < 360 ? 12.0 : 16.0;
    final sidePad = w < 360 ? 12.0 : 16.0;
    const radius = 26.0;

    return SizedBox(
      height: rowH,
      child: ListView.separated(
        controller: controller,
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: sidePad),
        physics: const NeverScrollableScrollPhysics(),
        // Disable user scrolling
        itemCount: loopItems.length,
        separatorBuilder: (_, __) => SizedBox(width: itemGap),
        itemBuilder: (context, index) {
          final label = loopItems[index];
          final color = widget.pastels[index % widget.pastels.length];
          final lottie = widget.lottiePath[label];
          final icon = widget.iconPath[label];

          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (lottie != null || icon != null)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: padH,
                    vertical: padV,
                  ),
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(radius),
                  ),
                  child: _Graphic(lottie: lottie, icon: icon, size: iconSize),
                ),
              if (lottie != null || icon != null) SizedBox(width: chipGap),
              Container(
                padding: EdgeInsets.symmetric(horizontal: padH, vertical: padV),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(radius),
                ),
                child: _Label(label, txtSize),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Renders Lottie / SVG / PNG with safe fallbacks.
class _Graphic extends StatelessWidget {
  final String? lottie;
  final String? icon;
  final double size;

  const _Graphic({this.lottie, this.icon, required this.size});

  @override
  Widget build(BuildContext context) {
    Widget? child;

    if (lottie != null) {
      child = Lottie.asset(
        lottie!,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => const SizedBox.shrink(),
      );
    } else if (icon != null) {
      if (icon!.toLowerCase().endsWith('.svg')) {
        child = SvgPicture.asset(
          icon!,
          fit: BoxFit.contain,
          placeholderBuilder: (_) => SizedBox(width: size, height: size),
        );
      } else {
        child = Image.asset(
          icon!,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => const SizedBox.shrink(),
        );
      }
    }

    return SizedBox(
      width: size,
      height: size,
      child: child ?? const SizedBox.shrink(),
    );
  }
}

/// Renders the label with special styling for specific text.
class _Label extends StatelessWidget {
  final String text;
  final double fontSize;

  const _Label(this.text, this.fontSize);

  @override
  Widget build(BuildContext context) {
    final base = TextStyle(
      fontFamily: 'Aclonica',
      fontSize: fontSize,
      color: Colors.black,
      height: 1.05,
      letterSpacing: 0.2,
      fontWeight: FontWeight.w600,
    );

    switch (text) {
      case 'Health Diet':
        return Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'Health ',
                style: base.copyWith(color: Colors.green),
              ),
              TextSpan(text: 'Diet', style: base),
            ],
          ),
        );
      case 'Foodlify Pass':
        return Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'Foodlify ',
                style: base.copyWith(color: primaryColor),
              ),
              TextSpan(text: 'Pass', style: base),
            ],
          ),
        );
      case 'Foodlify AI':
        return Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'Foodlify ',
                style: base.copyWith(color: primaryColor),
              ),
              TextSpan(text: 'AI', style: base),
            ],
          ),
        );
      default:
        return Text(text, style: base);
    }
  }
}
