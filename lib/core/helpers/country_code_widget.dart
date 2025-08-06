import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../constants/foodlify_style.dart';
import '../models/country_code.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomPhoneInput extends StatefulWidget {
  final TextEditingController controller;
  const CustomPhoneInput({super.key, required this.controller});

  @override
  State<CustomPhoneInput> createState() => _CustomPhoneInputState();
}

class _CustomPhoneInputState extends State<CustomPhoneInput> {
  Country selectedCountry = countries.first;

  void _openCountrySelectorModal() async {
    final TextEditingController searchController = TextEditingController();
    List<Country> filteredCountries = countries;

    final Country? picked = await showModalBottomSheet<Country>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return FractionallySizedBox(
              heightFactor: 0.5, // ✅ Half of screen height
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Search Bar
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: Colors.black12),
                      ),
                      child: TextField(
                        controller: searchController,
                        decoration: const InputDecoration(
                          hintText: 'Search country',
                          hintStyle: TextStyle(
                            color: Colors.black54,
                            fontWeight: FontWeight.w400,
                          ),
                          prefixIcon: Icon(Icons.search, color: Colors.black54),
                          border: InputBorder.none,
                          contentPadding:
                          EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        ),
                        onChanged: (value) {
                          setModalState(() {
                            filteredCountries = countries
                                .where((c) =>
                            c.name
                                .toLowerCase()
                                .contains(value.toLowerCase()) ||
                                c.dialCode.contains(value))
                                .toList();
                          });
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Country List
                    Expanded(
                      child: ListView.separated(
                        itemCount: filteredCountries.length,
                        separatorBuilder: (_, __) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final country = filteredCountries[index];
                          return ListTile(
                            leading: CircleAvatar(
                              radius: 14,
                              backgroundColor: Colors.white,
                              child: SvgPicture.asset(
                                country.flagAsset,
                                width: 20,
                                height: 20,
                              ),
                            ),
                            title: Text(
                              '${country.name} (${country.dialCode})',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            onTap: () => Navigator.pop(context, country),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    if (picked != null) {
      setState(() => selectedCountry = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    const borderColor = Color(0xFFFAFAFA);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Phone number',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            fontFamily: kFontFamily,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          height: 48,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.black, width:1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              GestureDetector(
                onTap: _openCountrySelectorModal,
                child: Container(
                  height: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: const BoxDecoration(
                    color: borderColor,
                    borderRadius: BorderRadius.horizontal(
                      left: Radius.circular(12),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        padding: const EdgeInsets.all(2),
                        child: SvgPicture.asset(
                          selectedCountry.flagAsset,
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(Icons.keyboard_arrow_down, size: 16),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: widget.controller,
                  keyboardType: TextInputType.phone,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    fontFamily: kFontFamily,
                    color: Colors.black,
                  ),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    isDense: true,
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),

                    prefixText: '${selectedCountry.dialCode} ',
                    prefixStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      fontFamily: kFontFamily,
                      color: Colors.black,
                    ),

                    // 👇 Hint includes dial code

                    hintStyle: const TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                ),

            ],
          ),
        ),
      ],
    );
  }
}




