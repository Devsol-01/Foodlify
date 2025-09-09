import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';

class FoodlifyScrollGrid extends StatefulWidget {
  const FoodlifyScrollGrid({super.key});

  @override
  State<FoodlifyScrollGrid> createState() => _FoodlifyScrollGridState();
}

class _FoodlifyScrollGridState extends State<FoodlifyScrollGrid> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  final List<String> labels = [
    "Bulky", "Foodlify AI", "Health Diet", "Family", "Campus",
    "Kitchen", "Delivery", "Bulk Sales", "Deal", "MarketPlace",
    "Drinks", "Office", "Deals", "Coupon", "Grocery",
    "Shopping Mall", "Group Order", "Hangout", "Pharmacies", "Foodlify Pass"
  ];

  final Map<String, String> svgIcons = {
    "Delivery": "assets/icons/delivery.svg",
    "Bulk Sales": "assets/icons/bulk_sales.svg",
    "Deal": "assets/icons/deal.svg",
    "MarketPlace": "assets/icons/marketplace.svg",
    "Drinks": "assets/icons/drinks.svg",
    "Office": "assets/icons/office.svg",
    "Coupon": "assets/icons/coupon.svg",
    "Group Order": "assets/icons/group_order.svg",
    "Pharmacies": "assets/icons/pharmacy.svg",
  };

  final Map<String, String> lottieAnimations = {
    "Foodlify AI": "assets/lottie/ai_breathing.json",
  };

  final List<Color> pastelColors = [
    Color(0xFFFDEFEF),
    Color(0xFFE6F4EA),
    Color(0xFFF5EDFD),
    Color(0xFFFFF4D9),
    Color(0xFFE7F3FF),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _slideAnimation = Tween<Offset>(begin: Offset(0, 0.1), end: Offset.zero).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rows = _splitIntoRows(labels, 4); // 4 items per row

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: Column(
              children: [
                // 🔹 Top bar with logo and guest
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset('assets/logo/foodlify_icon.png', height: 28),
                          SizedBox(width: 6),
                          Text(
                            "FOODLIFY",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFF58726),
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          "Continue as guest",
                          style: TextStyle(
                            color: Colors.black,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // 🔹 Scrollable rows
                Expanded(
                  child: Column(
                    children: List.generate(rows.length, (rowIndex) {
                      final isReversed = rowIndex % 2 == 1;
                      final row = rows[rowIndex];

                      return SizedBox(
                        height: 90,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          reverse: isReversed,
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          itemCount: row.length,
                          separatorBuilder: (_, __) => SizedBox(width: 10),
                          itemBuilder: (context, index) {
                            final label = row[index];
                            final bgColor = pastelColors[(rowIndex + index) % pastelColors.length];

                            return Container(
                              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                              decoration: BoxDecoration(
                                color: bgColor,
                                borderRadius: BorderRadius.circular(28),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (lottieAnimations.containsKey(label))
                                    Lottie.asset(
                                      lottieAnimations[label]!,
                                      width: 28,
                                      height: 28,
                                      repeat: true,
                                      animate: true,
                                    ),
                                  if (svgIcons.containsKey(label))
                                    SvgPicture.asset(
                                      svgIcons[label]!,
                                      width: 24,
                                      height: 24,
                                    ),
                                  if (svgIcons.containsKey(label) || lottieAnimations.containsKey(label))
                                    SizedBox(width: 6),
                                  buildRichLabel(label),
                                ],
                              ),
                            );
                          },
                        ),
                      );
                    }),
                  ),
                ),

                // 🔹 Bottom button
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFF58726),
                        elevation: 1,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: BorderSide(color: Color(0xFFF58726)),
                        ),
                      ),
                      onPressed: () {},
                      child: Text(
                        "Get Started",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildRichLabel(String label) {
    switch (label) {
      case "Foodlify AI":
        return RichText(
          text: TextSpan(
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            children: [
              TextSpan(text: "Foodlify ", style: TextStyle(color: Color(0xFFF58726))),
              TextSpan(text: "AI", style: TextStyle(color: Colors.black)),
            ],
          ),
        );
      case "Health Diet":
        return RichText(
          text: TextSpan(
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            children: [
              TextSpan(text: "Health ", style: TextStyle(color: Colors.green)),
              TextSpan(text: "Diet", style: TextStyle(color: Colors.black)),
            ],
          ),
        );
      case "Bulk Sales":
        return RichText(
          text: TextSpan(
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            children: [
              TextSpan(text: "Bulk ", style: TextStyle(color: Colors.blue)),
              TextSpan(text: "Sales", style: TextStyle(color: Colors.black)),
            ],
          ),
        );
      case "Foodlify Pass":
        return RichText(
          text: TextSpan(
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            children: [
              TextSpan(text: "Foodlify ", style: TextStyle(color: Color(0xFFF58726))),
              TextSpan(text: "Pass", style: TextStyle(color: Colors.black)),
            ],
          ),
        );
      default:
        return Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        );
    }
  }

  List<List<String>> _splitIntoRows(List<String> items, int itemsPerRow) {
    int totalRows = (items.length / itemsPerRow).ceil();
    return List.generate(totalRows, (i) {
      int start = i * itemsPerRow;
      int end = (start + itemsPerRow > items.length) ? items.length : start + itemsPerRow;
      return items.sublist(start, end);
    });
  }
}