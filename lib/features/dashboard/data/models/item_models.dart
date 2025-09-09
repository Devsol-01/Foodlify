// lib/features/items/domain/entities/item_models.dart

import '../../domain/entities/vendor_summary.dart';

/// High-level product kind that affects UI and compliance.
enum ProductKind { food, drink, grocery, pharmacy, beauty, household, other }

/// Minimal card data used in rails/grids across verticals.
class ItemSummary {
  final String id;
  final ProductKind kind;         // NEW
  final String vendorId;
  final String vendorName;
  final String title;
  final String imageUrl;
  final Price price;              // with discount support
  final bool hasOptions;          // true => open option picker
  final bool isFavorite;
  final double rating;
  final List<PromoBadge> promos;
  final List<LabelTag> tags;
  final ComplianceFlags compliance; // NEW

  const ItemSummary({
    required this.id,
    required this.kind,
    required this.vendorId,
    required this.vendorName,
    required this.title,
    required this.imageUrl,
    required this.price,
    this.hasOptions = false,
    this.isFavorite = false,
    this.rating = 0.0,
    this.promos = const [],
    this.tags = const [],
    this.compliance = const ComplianceFlags(),
  });
}

class Price {
  final Money current;       // effective price
  final Money? compareAt;    // crossed-out original price
  final Unit? per;           // e.g. per "500 ml", "1 pack", "1 tablet"
  const Price({required this.current, this.compareAt, this.per});
}

class Unit {
  final String label;        // "500 ml", "1 tablet", "2L", "250 g"
  final double? quantity;    // numeric if useful
  final String? system;      // "ml","g","tablet","pack"
  const Unit({required this.label, this.quantity, this.system});
}

/// Full details used by PDP/option picker. Attributes are vertical-aware.
class ItemDetails {
  final ItemSummary base;
  final String? description;
  final List<OptionGroup> groups;     // empty for simple items
  final ItemAttributes attrs;         // NEW: vertical specific fields
  final String? etag;
  final DateTime? lastModified;

  const ItemDetails({
    required this.base,
    this.description,
    this.groups = const [],
    this.attrs = const ItemAttributes(),
    this.etag,
    this.lastModified,
  });
}

/// Attribute bag: populate only what applies to that vertical.
class ItemAttributes {
  // Food/Drink
  final List<Allergen> allergens;     // e.g. ["nuts","gluten"]
  final Nutrition? nutrition;         // kcal, protein, etc.
  // Drinks
  final double? alcoholByVolume;      // % ABV
  // Pharmacy
  final bool? requiresPrescription;
  final String? activeIngredients;    // "Paracetamol 500mg"
  final String? dosage;               // "1 tablet every 8 hours"
  final DateTime? expiryDate;
  // Grocery/Household
  final String? packInfo;             // "6 x 330ml", "2 rolls"
  // Generic
  final Map<String, String> extra;    // flexible map for future

  const ItemAttributes({
    this.allergens = const [],
    this.nutrition,
    this.alcoholByVolume,
    this.requiresPrescription,
    this.activeIngredients,
    this.dosage,
    this.expiryDate,
    this.packInfo,
    this.extra = const {},
  });
}

class Nutrition {
  final int kcal;                // per portion or per 100g (state which in label)
  final double proteinG;
  final double fatG;
  final double carbsG;
  final String basisLabel;       // "per serving" / "per 100g"
  const Nutrition({
    required this.kcal,
    required this.proteinG,
    required this.fatG,
    required this.carbsG,
    required this.basisLabel,
  });
}

class Allergen { final String id; final String label; const Allergen(this.id, this.label); }

/// Option groups (single/multi) for add-ons, sizes, packs, etc.
class OptionGroup {
  final String id;
  final String name;
  final GroupType type;
  final int minSelect;
  final int maxSelect;
  final List<OptionItem> options;
  const OptionGroup({
    required this.id,
    required this.name,
    required this.type,
    this.minSelect = 0,
    this.maxSelect = 99,
    this.options = const [],
  });
}

enum GroupType { single, multi }

class OptionItem {
  final String id;
  final String label;             // "Large 500ml", "With Cheese"
  final Money? priceDelta;        // +₦300 (null/0 = free)
  final bool available;
  const OptionItem({
    required this.id,
    required this.label,
    this.priceDelta,
    this.available = true,
  });
}

/// Compliance bits shared across verticals (age, region, etc.)
class ComplianceFlags {
  final bool ageRestricted;       // e.g. alcohol
  final int? minAge;              // 18 / 21
  final List<String> regionLocks; // blocked markets
  const ComplianceFlags({
    this.ageRestricted = false,
    this.minAge,
    this.regionLocks = const [],
  });
}