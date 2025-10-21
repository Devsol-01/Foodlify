import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/constants/foodlify_style.dart'; // kFontFamily
import '../../../../../core/models/country_code.dart' as cc;

/// ─────────────────────────────────────────
///  Reusable CountryDropdownPhoneField
/// ─────────────────────────────────────────
class CountryDropdownPhoneField extends StatefulWidget {
  final TextEditingController controller;
  final cc.Country initialCountry;
  final ValueChanged<cc.Country> onCountryChanged;
  final double scale;

  const CountryDropdownPhoneField({
    super.key,
    required this.controller,
    required this.initialCountry,
    required this.onCountryChanged,
    this.scale = 1.0,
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
                constraints: const BoxConstraints(maxHeight: 300),
                child: Column(
                  children: [
                    // search bar
                    Padding(
                      padding: const EdgeInsets.all(8),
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
                    Expanded(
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
        style: TextStyle(fontFamily: kFontFamily, fontSize: 15 * s),
        decoration: InputDecoration(
          hintText: 'Enter phone number',
          hintStyle: TextStyle(
            fontFamily: kFontFamily,
            fontSize: 14 * s,
            color: Colors.black54,
          ),
          filled: true,
          fillColor: Colors.white,
          isDense: true,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 12 * s,
            vertical: 14 * s,
          ),
          prefixIcon: InkWell(
            onTap: _toggleDropdown,
            borderRadius: BorderRadius.circular(8 * s),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8 * s),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _CircleFlag(asset: _selected.flagAsset, size: 18 * s),
                  const SizedBox(width: 6),
                  Text(
                    _selected.dialCode,
                    style: TextStyle(
                      fontFamily: kFontFamily,
                      fontWeight: FontWeight.w700,
                      fontSize: 13 * s,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 18,
                    color: Colors.black54,
                  ),
                  Container(
                    width: 1,
                    height: 18,
                    margin: const EdgeInsets.only(left: 8),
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
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14 * s),
            borderSide: const BorderSide(color: Colors.black12),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14 * s),
            borderSide: const BorderSide(color: Colors.black),
          ),
        ),
      ),
    );
  }
}

/// Small circular flag widget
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
