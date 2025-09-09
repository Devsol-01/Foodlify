// lib/features/explore/domain/entities/explore_chip.dart

class ExploreChip {
  final String id;                 // "chinese", "pharmacy", "soft_drinks"
  final String label;
  final String iconSvg;            // circular SVG asset
  final String navigateToken;      // e.g. "tag=pharmacy" / "kind=drink"
  const ExploreChip({
    required this.id,
    required this.label,
    required this.iconSvg,
    required this.navigateToken,
  });
}