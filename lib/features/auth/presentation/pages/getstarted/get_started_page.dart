import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../core/constants/colors.dart'; // primaryColor, whiteColor, sat(), kText, kSub
import '../../../../../core/constants/foodlify_style.dart'; // kFontFamily
import '../../../../../core/models/country_code.dart'
    as cc; // alias to avoid Country type clash
import '../getstarted/otp_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool useEmail = true;

  final _email = TextEditingController();
  final _phone = TextEditingController();

  late cc.Country _selected;

  @override
  void initState() {
    super.initState();
    _selected = cc.countries.first; // default
  }

  @override
  void dispose() {
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  double _scale(BuildContext ctx) {
    final w = MediaQuery.of(ctx).size.width;
    return (w / 390).clamp(0.85, 1.25);
  }

  double _cap(double v, double s) => v * s;

  @override
  Widget build(BuildContext context) {
    final s = _scale(context);

    // header image metrics
    final headerH = _cap(240, s);
    final badgeSize = _cap(112, s);
    final badgeOverlap = badgeSize / 2;

    // input visuals
    final inputFill = Colors.white;
    final inputHint = Colors.black.withOpacity(.35);
    final inputText = const TextStyle(fontFamily: kFontFamily, fontSize: 15);
    final outline = OutlineInputBorder(
      borderRadius: BorderRadius.circular(_cap(14, s)),
      borderSide: const BorderSide(color: Colors.black12),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        top: true,
        bottom: false,
        child: Stack(
          children: [
            // 1) top background
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: headerH,
              child: Image.asset(
                'assets/images/background.png',
                fit: BoxFit.cover,
                alignment: Alignment.center,
                filterQuality: FilterQuality.high,
              ),
            ),

            // 2) white sheet
            Positioned.fill(
              top: headerH - badgeOverlap,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(28),
                ),
                child: Container(
                  color: Colors.white,
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(
                      _cap(24, s),
                      _cap(badgeOverlap + 20, s),
                      _cap(24, s),
                      _cap(24, s),
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 560),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // Title
                            Text(
                              "Let’s Get Started",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: kFontFamily,
                                fontSize: _cap(20, s),
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                            SizedBox(height: _cap(8, s)),
                            Text(
                              'Order meals, pick up prescriptions, and shop\n'
                              'groceries or household essentials—all with ease.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: kFontFamily,
                                fontSize: _cap(14, s),
                                height: 1.45,
                                color: Colors.black.withOpacity(0.75),
                              ),
                            ),
                            SizedBox(height: _cap(20, s)),

                            // ─── TOP INPUT (switches Email <-> Phone)
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 200),
                              switchInCurve: Curves.easeOut,
                              switchOutCurve: Curves.easeIn,
                              child: useEmail
                                  ? _EmailField(
                                      key: const ValueKey('emailField'),
                                      controller: _email,
                                      s: s,
                                      inputFill: inputFill,
                                      hintColor: inputHint,
                                      outline: outline,
                                      inputText: inputText,
                                    )
                                  : CountryDropdownPhoneField(
                                      key: const ValueKey('phoneField'),
                                      controller: _phone,
                                      initialCountry: _selected,
                                      onCountryChanged: (c) {
                                        setState(() => _selected = c);
                                      },
                                      scale: s,
                                      inputFill: inputFill,
                                      hintColor: inputHint,
                                      outline: outline,
                                      inputText: inputText,
                                    ),
                            ),

                            SizedBox(height: _cap(16, s)),

                            // ─── Primary CTA (text depends on mode)
                            SizedBox(
                              width: double.infinity,
                              height: _cap(56, s),
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const VerifyOtpScreen(),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primaryColor,
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      _cap(14, s),
                                    ),
                                  ),
                                  textStyle: TextStyle(
                                    fontFamily: kFontFamily,
                                    fontSize: _cap(16, s),
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                child: Text(
                                  useEmail
                                      ? 'Continue with Email'
                                      : 'Continue with Mobile',
                                  style: const TextStyle(
                                    fontFamily: kFontFamily,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(height: _cap(16, s)),

                            // ─── Or divider
                            Row(
                              children: [
                                const Expanded(
                                  child: Divider(color: Colors.black12),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: _cap(10, s),
                                  ),
                                  child: Text(
                                    'Or',
                                    style: TextStyle(
                                      fontFamily: kFontFamily,
                                      fontSize: _cap(13, s),
                                      color: Colors.black87,
                                    ),
                                  ),
                                ),
                                const Expanded(
                                  child: Divider(color: Colors.black12),
                                ),
                              ],
                            ),
                            SizedBox(height: _cap(14, s)),

                            // ─── Secondary switcher button (toggles the top input)
                            _SocialButton(
                              label: useEmail
                                  ? 'Continue with Mobile'
                                  : 'Continue with Email',
                              asset: useEmail
                                  ? 'assets/svgs/phone.svg'
                                  : 'assets/svgs/mail.svg',
                              s: s,
                              onPressed: () =>
                                  setState(() => useEmail = !useEmail),
                            ),
                            SizedBox(height: _cap(12, s)),

                            // Google
                            _SocialButton(
                              label: 'Continue with Google',
                              asset: 'assets/svgs/google_icon.svg',
                              s: s,
                              onPressed: () {},
                            ),
                            SizedBox(height: _cap(12, s)),

                            // Apple
                            _SocialButton(
                              label: 'Continue with Apple',
                              asset: 'assets/svgs/apple_icon.svg',
                              s: s,
                              onPressed: () {},
                            ),

                            SizedBox(height: _cap(18, s)),

                            // Terms
                            Text.rich(
                              TextSpan(
                                text:
                                    'By tapping “Continue” with Email, Mobile, Google, Apple, you agree you have read ',
                                style: TextStyle(
                                  fontFamily: kFontFamily,
                                  fontSize: _cap(12, s),
                                  color: Colors.black.withOpacity(0.85),
                                ),
                                children: const [
                                  TextSpan(
                                    text: 'Terms & Condition',
                                    style: TextStyle(
                                      color: primaryColor,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  TextSpan(text: ' and '),
                                  TextSpan(
                                    text: 'Privacy Policy',
                                    style: TextStyle(
                                      color: primaryColor,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // 3) logo badge
            Positioned(
              top: headerH - badgeSize,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: badgeSize,
                  height: badgeSize,
                  decoration: const BoxDecoration(
                    color: primaryColor,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x26F58726),
                        blurRadius: 24,
                        spreadRadius: 4,
                        offset: Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Image.asset(
                      'assets/images/logo.png',
                      width: _cap(60, s),
                      height: _cap(60, s),
                      filterQuality: FilterQuality.high,
                    ),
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

/// ───────────────── Sub-widgets ─────────────────

class _EmailField extends StatelessWidget {
  final TextEditingController controller;
  final double s;
  final Color inputFill;
  final Color hintColor;
  final OutlineInputBorder outline;
  final TextStyle inputText;

  const _EmailField({
    super.key,
    required this.controller,
    required this.s,
    required this.inputFill,
    required this.hintColor,
    required this.outline,
    required this.inputText,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.emailAddress,
      cursorColor: Colors.black,
      style: inputText.copyWith(fontSize: 15 * s),
      decoration: InputDecoration(
        hintText: 'Label@email.com',
        hintStyle: TextStyle(
          color: hintColor,
          fontFamily: kFontFamily,
          fontSize: 14 * s,
        ),
        filled: true,
        fillColor: inputFill,
        isDense: true,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 12 * s,
          vertical: 14 * s,
        ),
        prefixIcon: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12 * s),
          child: SvgPicture.asset(
            'assets/svgs/mail.svg',
            width: 18 * s,
            height: 18 * s,
            colorFilter: const ColorFilter.mode(
              Colors.black54,
              BlendMode.srcIn,
            ),
          ),
        ),
        prefixIconConstraints: BoxConstraints(
          minWidth: 42 * s,
          minHeight: 42 * s,
        ),
        enabledBorder: outline,
        focusedBorder: outline.copyWith(
          borderSide: const BorderSide(color: Colors.black),
        ),
      ),
    );
  }
}

/// Reusable inline dropdown phone field (searchable)
class CountryDropdownPhoneField extends StatefulWidget {
  final TextEditingController controller;
  final cc.Country initialCountry;
  final ValueChanged<cc.Country> onCountryChanged;
  final double scale;

  // match email visuals
  final Color inputFill;
  final Color hintColor;
  final OutlineInputBorder outline;
  final TextStyle inputText;

  const CountryDropdownPhoneField({
    super.key,
    required this.controller,
    required this.initialCountry,
    required this.onCountryChanged,
    required this.scale,
    required this.inputFill,
    required this.hintColor,
    required this.outline,
    required this.inputText,
  });

  @override
  State<CountryDropdownPhoneField> createState() =>
      _CountryDropdownPhoneFieldState();
}

class _CountryDropdownPhoneFieldState extends State<CountryDropdownPhoneField> {
  late cc.Country _selected;
  final _search = TextEditingController();
  final LayerLink _link = LayerLink();
  OverlayEntry? _overlay;
  List<cc.Country> _list = [];

  @override
  void initState() {
    super.initState();
    _selected = widget.initialCountry;
    _list = cc.countries;
  }

  void _toggleDropdown() {
    if (_overlay == null) {
      _overlay = _buildOverlay();
      Overlay.of(context).insert(_overlay!);
    } else {
      _overlay?.remove();
      _overlay = null;
    }
  }

  OverlayEntry _buildOverlay() {
    final renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;
    final s = widget.scale;

    return OverlayEntry(
      builder: (context) {
        return Positioned(
          width: size.width,
          child: CompositedTransformFollower(
            link: _link,
            showWhenUnlinked: false,
            offset: Offset(0, size.height + 4),
            child: Material(
              elevation: 4,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                color: whiteColor,
                constraints: const BoxConstraints(maxHeight: 300),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // search bar
                    Padding(
                      padding: EdgeInsets.all(8 * s),
                      child: TextField(
                        controller: _search,
                        onChanged: (q) {
                          setState(() {
                            _list = cc.countries
                                .where(
                                  (c) =>
                                      c.name.toLowerCase().contains(
                                        q.toLowerCase(),
                                      ) ||
                                      c.dialCode.contains(q) ||
                                      c.code.toLowerCase().contains(
                                        q.toLowerCase(),
                                      ),
                                )
                                .toList();
                          });
                          _overlay?.markNeedsBuild();
                        },
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.search, size: 20),
                          hintText: 'Search country or code',
                          hintStyle: TextStyle(
                            fontFamily: kFontFamily,
                            fontSize: 14,
                          ),
                          isDense: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 12,
                          ),
                        ),
                      ),
                    ),
                    const Divider(height: 1),
                    // list
                    Flexible(
                      child: ListView.separated(
                        padding: EdgeInsets.zero,
                        itemCount: _list.length,
                        separatorBuilder: (_, __) => const Divider(height: 1),
                        itemBuilder: (_, i) {
                          final c = _list[i];
                          return ListTile(
                            onTap: () {
                              setState(() => _selected = c);
                              widget.onCountryChanged(c);
                              _toggleDropdown();
                            },
                            leading: _CircleFlag(asset: c.flagAsset, size: 20),
                            title: Text(
                              '${c.name} (${c.code})',
                              style: const TextStyle(fontFamily: kFontFamily),
                            ),
                            trailing: Text(
                              c.dialCode,
                              style: const TextStyle(
                                fontFamily: kFontFamily,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _overlay?.remove();
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.scale;
    return CompositedTransformTarget(
      link: _link,
      child: TextField(
        controller: widget.controller,
        keyboardType: TextInputType.phone,
        cursorColor: Colors.black,
        style: widget.inputText.copyWith(fontSize: 15 * s),
        decoration: InputDecoration(
          hintText: 'Enter phone number',
          hintStyle: TextStyle(
            fontFamily: kFontFamily,
            fontSize: 14 * s,
            color: widget.hintColor,
          ),
          filled: true,
          fillColor: widget.inputFill,
          isDense: true,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 12 * s,
            vertical: 14 * s,
          ),
          prefixIcon: InkWell(
            onTap: _toggleDropdown,
            borderRadius: BorderRadius.circular(10 * s),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8 * s),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _CircleFlag(asset: _selected.flagAsset, size: 18 * s),
                  SizedBox(width: 6 * s),
                  Text(
                    _selected.dialCode,
                    style: TextStyle(
                      fontFamily: kFontFamily,
                      fontWeight: FontWeight.w700,
                      fontSize: 13 * s,
                    ),
                  ),
                  SizedBox(width: 6 * s),
                  const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 18,
                    color: Colors.black54,
                  ),
                  Container(
                    width: 1,
                    height: 18,
                    margin: EdgeInsets.only(left: 8 * s),
                    color: Colors.black12,
                  ),
                ],
              ),
            ),
          ),
          prefixIconConstraints: BoxConstraints(
            minWidth: 76 * s,
            minHeight: 42 * s,
          ),
          enabledBorder: widget.outline,
          focusedBorder: widget.outline.copyWith(
            borderSide: const BorderSide(color: Colors.black),
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final String label;
  final String asset;
  final double s;
  final VoidCallback onPressed;

  const _SocialButton({
    required this.label,
    required this.asset,
    required this.s,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52 * s,
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          side: const BorderSide(color: Colors.black12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14 * s),
          ),
          padding: EdgeInsets.symmetric(horizontal: 12 * s),
        ),
        child: Row(
          children: [
            SvgPicture.asset(asset, width: 22 * s, height: 22 * s),
            SizedBox(width: 12 * s),
            Expanded(
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: kFontFamily,
                  fontSize: 15 * s,
                  color: Colors.black,
                ),
              ),
            ),
            Opacity(
              opacity: 0,
              child: SizedBox(width: 22 * s, height: 22 * s),
            ),
          ],
        ),
      ),
    );
  }
}

class _CircleFlag extends StatelessWidget {
  final String asset;
  final double size;
  const _CircleFlag({required this.asset, required this.size});

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: SizedBox(
        width: size,
        height: size,
        child: SvgPicture.asset(asset, fit: BoxFit.cover),
      ),
    );
  }
}
