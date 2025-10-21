// class ProductId { /* VO (uuid) */ }
// class VendorId  { /* VO (uuid) */ }
// class ImageUrl  { /* VO (https) */ }
// class Money     { /* currency + minor units */ }
// class Rating    { /* 0..5 + count */ }

import 'package:foodlify/features/products/domain/entities/product_value_objects.dart';

class ProductSummary {
  final ProductId id;
  final VendorId vendorId;
  final String title;
  final ImageUrl? image;
  final Money price;
  final bool hasOptions; // simple vs optional/variant flows
  final bool isFavorite;
  final Rating? rating;
  final List<String> tags; // display tags
  const ProductSummary(
    this.id,
    this.vendorId,
    this.title,
    this.image,
    this.price,
    this.hasOptions,
    this.isFavorite,
    this.rating,
    this.tags,
  );
}

class ProductDetails {
  final ProductSummary base;
  final String? description;
  final List<OptionGroup> groups; // sizes/addons/etc
  const ProductDetails(this.base, this.description, this.groups);
}

enum GroupType { single, multi }

class OptionGroup {
  final String id;
  final String name;
  final GroupType type;
  final int minSelect;
  final int maxSelect;
  final List<OptionItem> options;
  const OptionGroup(
    this.id,
    this.name,
    this.type,
    this.minSelect,
    this.maxSelect,
    this.options,
  );
}

class OptionItem {
  final String id;
  final String label;
  final Money? priceDelta;
  const OptionItem(this.id, this.label, this.priceDelta);
}
