// // lib/features/feed/domain/entities/section.dart
// class Section<T> {
//   final SectionMeta meta;
//   final List<T> data;
//   final String? nextCursor; // for paging / “View more”
//   const Section({required this.meta, required this.data, this.nextCursor});
// }
//
// class SectionMeta {
//   final String title;                  // e.g. "Featured", "Pharmacy"
//   final String? subtitle;              // e.g. "Sponsored", "Recommended"
//   final bool sponsored;
//   final String? viewMoreToken;         // route/filter token for "View more"
//   final SectionKind kind;              // layout hint
//   final DisplayHints hints;
//   const SectionMeta({
//     required this.title,
//     this.subtitle,
//     this.sponsored = false,
//     this.viewMoreToken,
//     this.kind = SectionKind.unknown,
//     this.hints = const DisplayHints(),
//   });
// }
//
// enum SectionKind {
//   featuredVendors,
//   vendors,
//   featuredItems,
//   items,
//   exploreChips,
//   unknown,
// }
//
// class DisplayHints {
//   final double cardAspect;   // width/height
//   final double density;      // 1 normal, >1 dense
//   final bool showRibbons;
//   final bool showFavorite;
//   const DisplayHints({
//     this.cardAspect = 1.2,
//     this.density = 1.0,
//     this.showRibbons = true,
//     this.showFavorite = true,
//   });
// }
