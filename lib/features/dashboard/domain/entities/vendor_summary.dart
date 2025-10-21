// lib/features/vendors/domain/entities/vendor_summary.dart
class VendorSummary {
  final String id;
  final String name;
  final String? tagline;
  final String heroImageUrl;
  final String? logoUrl;
  final double rating;
  final int ratingCount;
  final DistanceInfo distance;
  final EtaInfo eta;
  final DeliveryInfo delivery;
  final List<LabelTag> tags;
  final List<PromoBadge> promos;
  final bool isOpen;
  final bool isFavorite;
  final List<String> collections; // e.g. ["pharmacy","grocery"]
  final Vertical vertical; // NEW: dominant vertical of this vendor
  const VendorSummary({
    required this.id,
    required this.name,
    this.tagline,
    required this.heroImageUrl,
    this.logoUrl,
    required this.rating,
    required this.ratingCount,
    required this.distance,
    required this.eta,
    required this.delivery,
    this.tags = const [],
    this.promos = const [],
    this.isOpen = true,
    this.isFavorite = false,
    this.collections = const [],
    this.vertical = Vertical.generic,
  });
}

enum Vertical {
  restaurant,
  grocery,
  pharmacy,
  drinks,
  beauty,
  household,
  generic,
}

class DistanceInfo {
  final double kilometers;
  const DistanceInfo(this.kilometers);
}

class EtaInfo {
  final int minutes;
  const EtaInfo(this.minutes);
}

class DeliveryInfo {
  final String mode; // "courier" | "pickup" | "both"
  final Money? fee; // null means “Free”
  const DeliveryInfo({required this.mode, this.fee});
}

class PromoBadge {
  final String text;
  final String? iconSvg;
  const PromoBadge(this.text, {this.iconSvg});
}

class LabelTag {
  final String id;
  final String label;
  const LabelTag(this.id, this.label);
}

class Money {
  final String currency;
  final int minor;
  const Money(this.currency, this.minor);
}
