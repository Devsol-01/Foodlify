// import 'package:flutter/material.dart';
//
// // Your domain entities
// import '../../data/models/item_models.dart';
// import '../../domain/entities/explore_chip.dart';
// import '../../domain/entities/sample.dart';
// import '../../domain/entities/section.dart';
// import '../../domain/entities/vendor_summary.dart';
//
// const _font = 'Satoshi';
//
// class GroupedFeedDemo extends StatelessWidget {
//   const GroupedFeedDemo({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     // You’re already providing `demoFeed` from sample_data.dart
//     final sections = demoFeed;
//
//     return SliverList.builder(
//       itemCount: sections.length,
//       itemBuilder: (context, i) {
//         final s = sections[i];
//         switch (s.meta.kind) {
//           case SectionKind.featuredVendors:
//           case SectionKind.vendors:
//             return _SectionShell(
//               meta: s.meta,
//               child: _VendorsRow(vendors: (s.data as List<VendorSummary>)),
//             );
//           case SectionKind.items:
//             return _SectionShell(
//               meta: s.meta,
//               child: _ItemsRow(items: (s.data as List<ItemSummary>)),
//             );
//           case SectionKind.exploreChips:
//             return _SectionShell(
//               meta: s.meta,
//               child: _ExploreChipsRow(chips: (s.data as List<ExploreChip>)),
//             );
//           case SectionKind.featuredItems:
//             // TODO: Handle this case.
//             throw UnimplementedError();
//           case SectionKind.unknown:
//             // TODO: Handle this case.
//             throw UnimplementedError();
//         }
//       },
//     );
//   }
// }
//
// class _SectionShell extends StatelessWidget {
//   final SectionMeta meta;
//   final Widget child;
//
//   const _SectionShell({required this.meta, required this.child});
//
//   @override
//   Widget build(BuildContext context) {
//     final isTablet = MediaQuery.of(context).size.width >= 720;
//     final hPad = isTablet ? 24.0 : 16.0;
//     final top = isTablet ? 18.0 : 14.0;
//     final bottom = isTablet ? 14.0 : 12.0;
//
//     return Padding(
//       padding: EdgeInsets.fromLTRB(hPad, top, hPad, bottom),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _SectionHeader(meta: meta),
//           const SizedBox(height: 10),
//           child,
//         ],
//       ),
//     );
//   }
// }
//
// class _SectionHeader extends StatelessWidget {
//   final SectionMeta meta;
//
//   const _SectionHeader({required this.meta});
//
//   @override
//   Widget build(BuildContext context) {
//     final isTablet = MediaQuery.of(context).size.width >= 720;
//
//     return Row(
//       children: [
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 meta.title,
//                 style: TextStyle(
//                   fontFamily: _font,
//                   fontSize: isTablet ? 20 : 18,
//                   fontWeight: FontWeight.w600, // not bold-bolding, just semi
//                   letterSpacing: -0.2,
//                   color: const Color(0xFF1D1D1F),
//                 ),
//               ),
//               if ((meta.subtitle ?? '').isNotEmpty)
//                 Text(
//                   meta.subtitle!,
//                   style: TextStyle(
//                     fontFamily: _font,
//                     fontSize: isTablet ? 12 : 11,
//                     fontWeight: FontWeight.w400, // light
//                     color: const Color(0xFF8E8E93),
//                   ),
//                 ),
//             ],
//           ),
//         ),
//         if ((meta.viewMoreToken ?? '').isNotEmpty)
//           TextButton(
//             onPressed: () {
//               // TODO: Navigator.push(...) using meta.viewMoreToken
//             },
//             style: TextButton.styleFrom(
//               foregroundColor: const Color(0xFFFF5A1F),
//               padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//               minimumSize: Size.zero,
//               tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//             ),
//             child: Text(
//               'View more',
//               style: TextStyle(
//                 fontFamily: _font,
//                 fontSize: isTablet ? 14 : 13,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ),
//       ],
//     );
//   }
// }
//
// /* ---------------------------- Vendors (compact) --------------------------- */
//
// class _VendorsRow extends StatelessWidget {
//   final List<VendorSummary> vendors;
//
//   const _VendorsRow({required this.vendors});
//
//   @override
//   Widget build(BuildContext context) {
//     final isTablet = MediaQuery.of(context).size.width >= 720;
//     final cardW = isTablet ? 280.0 : 232.0;    // ⬅ smaller width
//     final imgH  = isTablet ? 150.0 : 124.0;    // ⬅ smaller image height
//     final r     = isTablet ? 16.0 : 14.0;
//
//     return SizedBox(
//       height: imgH + 74, // image + text area
//       child: ListView.separated(
//         scrollDirection: Axis.horizontal,
//         itemCount: vendors.length,
//         separatorBuilder: (_, __) => const SizedBox(width: 12),
//         itemBuilder: (context, i) {
//           final v = vendors[i];
//           return SizedBox(
//             width: cardW,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 _SafeNetImage(
//                   v.heroImageUrl,
//                   height: imgH,
//                   width: cardW,
//                   borderRadius: r,
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   v.name,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: TextStyle(
//                     fontFamily: _font,
//                     fontSize: isTablet ? 16 : 15,
//                     fontWeight: FontWeight.w500, // not bold
//                     color: const Color(0xFF1D1D1F),
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Row(
//                   children: [
//                     const Icon(Icons.star_rounded, size: 16, color: Color(0xFFFFB300)),
//                     const SizedBox(width: 4),
//                     Text(
//                       v.rating.toStringAsFixed(1),
//                       style: TextStyle(
//                         fontFamily: _font,
//                         fontSize: isTablet ? 12 : 11,
//                         fontWeight: FontWeight.w400,
//                         color: const Color(0xFF4C4C4C),
//                       ),
//                     ),
//                     const SizedBox(width: 10),
//                     _dot(),
//                     const SizedBox(width: 10),
//                     Text(
//                       '${v.distance.km} km',
//                       style: TextStyle(
//                         fontFamily: _font,
//                         fontSize: isTablet ? 12 : 11,
//                         fontWeight: FontWeight.w400,
//                         color: const Color(0xFF4C4C4C),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
//
// /* ----------------------------- Items (compact) ---------------------------- */
//
// class _ItemsRow extends StatelessWidget {
//   final List<ItemSummary> items;
//
//   const _ItemsRow({required this.items});
//
//   @override
//   Widget build(BuildContext context) {
//     final isTablet = MediaQuery.of(context).size.width >= 720;
//     final cardW = isTablet ? 260.0 : 220.0;
//     final imgH  = isTablet ? 150.0 : 120.0;
//     final r     = isTablet ? 16.0 : 14.0;
//
//     return SizedBox(
//       height: imgH + 84, // image + text/price
//       child: ListView.separated(
//         scrollDirection: Axis.horizontal,
//         itemCount: items.length,
//         separatorBuilder: (_, __) => const SizedBox(width: 12),
//         itemBuilder: (context, i) {
//           final it = items[i];
//           return SizedBox(
//             width: cardW,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 _SafeNetImage(
//                   it.imageUrl,
//                   height: imgH,
//                   width: cardW,
//                   borderRadius: r,
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   it.title,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: TextStyle(
//                     fontFamily: _font,
//                     fontSize: isTablet ? 16 : 15,
//                     fontWeight: FontWeight.w500, // not bold
//                     color: const Color(0xFF1D1D1F),
//                   ),
//                 ),
//                 const SizedBox(height: 2),
//                 Text(
//                   it.vendorName ?? '',
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: TextStyle(
//                     fontFamily: _font,
//                     fontSize: isTablet ? 12 : 11,
//                     fontWeight: FontWeight.w400,
//                     color: const Color(0xFF8E8E93),
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   it.price.current.pretty, // your Money -> string
//                   style: TextStyle(
//                     fontFamily: _font,
//                     fontSize: isTablet ? 14 : 13,
//                     fontWeight: FontWeight.w500,
//                     color: const Color(0xFF1D1D1F),
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
//
// /* ------------------------------ Explore chips ----------------------------- */
//
// class _ExploreChipsRow extends StatelessWidget {
//   final List<ExploreChip> chips;
//
//   const _ExploreChipsRow({required this.chips});
//
//   @override
//   Widget build(BuildContext context) {
//     final isTablet = MediaQuery.of(context).size.width >= 720;
//     final radius = isTablet ? 24.0 : 22.0;
//
//     return SizedBox(
//       height: isTablet ? 88 : 80,
//       child: ListView.separated(
//         scrollDirection: Axis.horizontal,
//         itemCount: chips.length,
//         separatorBuilder: (_, __) => const SizedBox(width: 12),
//         itemBuilder: (context, i) {
//           final c = chips[i];
//           return Container(
//             padding: EdgeInsets.symmetric(horizontal: isTablet ? 14 : 12),
//             decoration: BoxDecoration(
//               color: const Color(0xFFF4F4F5),
//               borderRadius: BorderRadius.circular(radius),
//             ),
//             child: Center(
//               child: Text(
//                 c.label,
//                 style: TextStyle(
//                   fontFamily: _font,
//                   fontSize: isTablet ? 14 : 13,
//                   fontWeight: FontWeight.w500,
//                   color: const Color(0xFF1D1D1F),
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
//
// /* --------------------------- Safe image (fallback) ------------------------ */
//
// class _SafeNetImage extends StatelessWidget {
//   final String url;
//   final double height;
//   final double width;
//   final double borderRadius;
//
//   const _SafeNetImage({
//     required this.url,
//     required this.height,
//     required this.width,
//     required this.borderRadius,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(borderRadius),
//       child: Image.network(
//         url,
//         height: height,
//         width: width,
//         fit: BoxFit.cover,
//         // If Unsplash (or any URL) 404s, don’t crash—show a placeholder.
//         errorBuilder: (_, __, ___) => Container(
//           height: height,
//           width: width,
//           color: const Color(0xFFE9E9EB),
//           alignment: Alignment.center,
//           child: const Icon(Icons.image_not_supported_outlined,
//               size: 24, color: Color(0xFFB0B0B6)),
//         ),
//         // quick low-opacity fade
//         frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
//           if (wasSynchronouslyLoaded) return child;
//           return AnimatedOpacity(
//             opacity: frame == null ? 0 : 1,
//             duration: const Duration(milliseconds: 220),
//             child: child,
//           );
//         },
//       ),
//     );
//   }
// }
//
// Widget _dot() => Container(
//   width: 4,
//   height: 4,
//   decoration: const BoxDecoration(
//     shape: BoxShape.circle,
//     color: Color(0xFFCACACE),
//   ),
// );
