import 'package:foodlify/features/products/domain/entities/product_type_entities.dart';

import 'product_value_objects.dart';


/// Lightweight vendor card
class VendorSummary {
  final VendorId id;
  final String name;
  final String? tagline;

  /// Images
  final ImageUrl? logoUrl;
  final ImageUrl? heroImageUrl;

  /// Reputation & metrics
  final Rating rating;       // e.g. 4.5 (0..5)
  final int ratingCount;     // e.g. 152

  /// Logistics
  final Money deliveryFee;   // currency-aware
  final EtaMinutes eta;      // e.g. 25–35 mins encapsulated in VO
  final DistanceKm distance; // distance VO

  /// State
  final bool isOpen;
  final bool isFavorite;

  /// Classification / marketing
  final List<String> tags;        // e.g. ["fast_food","burger"]
  final List<String> categories;  // e.g. ["american","grill"]
  final List<String> promos;      // small labels like "10% off"
  final List<String> collections; // e.g. ["restaurant","pharmacy","grocery"]

  const VendorSummary({
    required this.id,
    required this.name,
    this.tagline,
    this.logoUrl,
    this.heroImageUrl,
    required this.rating,
    required this.ratingCount,
    required this.deliveryFee,
    required this.eta,
    required this.distance,
    required this.isOpen,
    required this.isFavorite,
    this.tags = const [],
    this.categories = const [],
    this.promos = const [],
    this.collections = const [],
  });

  /// Optional helper you can keep or remove.
  VendorSummary copyWith({
    VendorId? id,
    String? name,
    String? tagline,
    ImageUrl? logoUrl,
    ImageUrl? heroImageUrl,
    Rating? rating,
    int? ratingCount,
    Money? deliveryFee,
    EtaMinutes? eta,
    DistanceKm? distance,
    bool? isOpen,
    bool? isFavorite,
    List<String>? tags,
    List<String>? categories,
    List<String>? promos,
    List<String>? collections,
  }) {
    return VendorSummary(
      id: id ?? this.id,
      name: name ?? this.name,
      tagline: tagline ?? this.tagline,
      logoUrl: logoUrl ?? this.logoUrl,
      heroImageUrl: heroImageUrl ?? this.heroImageUrl,
      rating: rating ?? this.rating,
      ratingCount: ratingCount ?? this.ratingCount,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      eta: eta ?? this.eta,
      distance: distance ?? this.distance,
      isOpen: isOpen ?? this.isOpen,
      isFavorite: isFavorite ?? this.isFavorite,
      tags: tags ?? this.tags,
      categories: categories ?? this.categories,
      promos: promos ?? this.promos,
      collections: collections ?? this.collections,
    );
  }
}


/// Lightweight product card
class ItemSummary {
  final ProductId id;
  final VendorId vendorId;
  final String title;
  final ImageUrl? imageUrl;
  final Money price;
  final bool hasOptions;
  final bool isFavorite;
  final Rating? rating;
  final List<String> tags;
  final List<String> promos;

  ItemSummary({
    required this.id,
    required this.vendorId,
    required this.title,
    this.imageUrl,
    required this.price,
    required this.hasOptions,
    required this.isFavorite,
    this.rating,
    this.tags = const [],
    this.promos = const [],
  });
}

/// Section of feed (vendors, items, or ads)
class Section<T> {
  final String title;
  final String? subtitle;
  final bool sponsored;
  final String kind; // vendors | items | explore | ads
  final List<T> data;
  final Cursor? nextCursor;

  Section({
    required this.title,
    this.subtitle,
    this.sponsored = false,
    required this.kind,
    required this.data,
    this.nextCursor,
  });
}

/// Search history entry
class SearchEntry {
  final String id; // uuid or hash of query
  final QueryText query;
  final DateTime createdAt;
  final DateTime lastUsedAt;

  SearchEntry({
    required this.id,
    required this.query,
    required this.createdAt,
    required this.lastUsedAt,
  });
}


/// Category entity (UI-friendly name + machine token)
class Category {
  final String id; // uuid or slug
  final CategoryName name;
  final String? description;
  final String? iconAsset; // optional local svg/png

  Category({
    required this.id,
    required this.name,
    this.description,
    this.iconAsset,
  });
}

/// Tag entity
class Tag {
  final String id; // uuid or slug
  final TagName name;

  Tag({required this.id, required this.name});
}

/// Collection entity (groups vendors/items, appears in dashboard menu)
class Collection {
  final String id; // uuid or slug
  final String label;
  final CollectionToken token;
  final String? iconAsset;
  final String? backgroundHex;

  Collection({
    required this.id,
    required this.label,
    required this.token,
    this.iconAsset,
    this.backgroundHex,
  });
}



/// Simple type aliases (you can replace with dedicated VOs if you prefer).
typedef Cursor = String; // server paging cursor
typedef ViewMoreToken = String; // server token for opening a lane
typedef CollectionKey = String; // 'restaurant','grocery','pharmacy',...
typedef TagKey = String; // 'fast_food','deals','local',...

/// Ad creative shown in feed/lanes.
class AdPlacement {
  final String slot; // e.g. "home_top","home_lane_2"
  final String creativeId;
  final String imageUrl; // (or videoUrl if you support it)
  final String? clickUrl;
  final Map<String, String>
  targeting; // {city:'Lagos', collection:'restaurant'}
  const AdPlacement({
    required this.slot,
    required this.creativeId,
    required this.imageUrl,
    this.clickUrl,
    this.targeting = const {},
  });
}

/// A named group of items (e.g. "Featured", "Recommended") for mixed or product-only lanes.
class GroupItem {
  final String id; // opaque id from server
  final String title; // "Featured"
  final String? subtitle; // "Sponsored"
  final List<ProductSummary> items; // products in this group
  const GroupItem({
    required this.id,
    required this.title,
    this.subtitle,
    required this.items,
  });
}

/// A vendor’s menu taxonomy category (for Restaurants/Pharmacy/etc.)
class MenuCategory {
  final String id; // server category id
  final String name; // "Burgers", "Pain relief"
  final String? description;
  final int? itemCount;
  const MenuCategory({
    required this.id,
    required this.name,
    this.description,
    this.itemCount,
  });
}

/// A paged slice of a vendor menu category.
class MenuSectionPage {
  final MenuCategory category;
  final List<ProductSummary> items;
  final Cursor? nextCursor; // null if last page
  const MenuSectionPage({
    required this.category,
    required this.items,
    required this.nextCursor,
  });
}

/// Optional richer vendor profile used by the vendor screen.


class VendorDetails extends VendorSummary {
  final String? description;
  final String? phone;
  final String? address;
  final List<String> banners; // image URLs for header carousel
  final bool? sponsored;

  const VendorDetails({
    // summary fields
    required super.id,
    required super.name,
    super.tagline,
    super.logoUrl,
    super.heroImageUrl,
    required super.rating,
    required super.ratingCount,
    required super.deliveryFee,
    required super.eta,
    required super.distance,
    required super.isOpen,
    required super.isFavorite,
    super.tags,
    super.categories,
    super.promos,
    super.collections,

    // extra details
    this.description,
    this.phone,
    this.address,
    this.banners = const [],
    this.sponsored,
  });
}
