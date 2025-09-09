// lib/features/products/domain/repositories/i_products_repository.dart
import 'package:dartz/dartz.dart';

import '../entities/product_enitites.dart';
import '../entities/product_failure.dart'; // ProductId, ProductSummary, ProductDetails, etc.
import '../entities/product_type_entities.dart';
import '../entities/product_value_objects.dart' hide Cursor;
import '../entities/vendor_entities.dart'; // VendorId, VendorSummary, etc.
// Create tiny entities below (or move them to your /entities if you prefer).

/// Products repository contract (domain layer).
abstract class ProductsRepository {
  // ───────────────────────────── FEED / HOME ─────────────────────────────

  /// Cold boot: return cached feed instantly (if any).
  /// Caller may fire a separate refresh use case to update in background.
  Future<Either<ProductFailure, List<Section<dynamic>>>> getHomeFeed({
    CollectionKey? collection, // 'restaurant','pharmacy',...
    String? geoHashOrCity, // from location layer
  });

  /// Fetch one “view more” lane page by token/cursor (used by horizontal lanes).
  Future<Either<ProductFailure, Section<dynamic>>> getSectionPage({
    required ViewMoreToken viewMoreToken,
    Cursor? cursor, // null for first page
  });

  /// Location/taxonomy-targeted ad placements.
  Future<Either<ProductFailure, List<AdPlacement>>> getAdPlacements({
    required List<String> slots, // e.g. ['home_top','home_lane_2']
    String? geoHashOrCity,
    CollectionKey? collection,
    List<TagKey> tags = const [],
  });

  // ───────────────────────────── SEARCH ─────────────────────────────

  /// Full-text search over products; repository persists query for recents.
  Future<Either<ProductFailure, List<ProductSummary>>> searchProducts({
    required String query,
    CollectionKey? collection,
    List<TagKey> tags = const [],
    int limit = 20,
  });

  /// Persist a query explicitly (e.g., when user taps submit).
  Future<Either<ProductFailure, Unit>> saveSearchQuery(String query);

  /// Fetch most recent queries (for typeahead/history).
  Future<Either<ProductFailure, List<String>>> getRecentSearches({
    int max = 10,
  });

  // ───────────────────────────── PRODUCTS ─────────────────────────────

  /// Full details including options, groups, nutrition/attributes (mixed verticals).
  Future<Either<ProductFailure, ProductDetails>> getProductDetails(
    ProductId id,
  );

  /// Optimistic favorite toggle (reconcile on failure).
  Future<Either<ProductFailure, Unit>> toggleFavorite({
    required ProductId productId,
    required bool setTo,
  });

  // ───────────────────────────── VENDORS ─────────────────────────────

  /// Vendor profile; distance/ETA/delivery fee can be geo-dependent server-side.
  Future<Either<ProductFailure, VendorDetails>> getVendorDetails({
    required VendorId vendorId,
    String? geoHashOrCity,
  });

  /// Vendors nearby (supports collection/tags; paged via cursor).
  Future<Either<ProductFailure, Section<VendorSummary>>> getVendorsNearby({
    String? geoHashOrCity,
    CollectionKey? collection,
    List<TagKey> tags = const [],
    Cursor? cursor,
    int pageSize = 20,
  });

  /// Vendor menu taxonomy (category list).
  Future<Either<ProductFailure, List<MenuCategory>>> getVendorMenuCategories({
    required VendorId vendorId,
  });

  /// Paged items within a vendor menu category.
  Future<Either<ProductFailure, MenuSectionPage>> getVendorMenuPage({
    required VendorId vendorId,
    required String categoryId,
    Cursor? cursor,
    int pageSize = 20,
  });

  // ───────────────────────────── GROUPED / THEMES ─────────────────────────────

  /// Server-curated item groups (e.g., “Featured”, “Recommended”).
  Future<Either<ProductFailure, List<GroupItem>>> getGroupedItems({
    String? geoHashOrCity,
    CollectionKey? collection,
    List<TagKey> tags = const [],
  });

  // ───────────────────────────── CACHING / PREFETCH ─────────────────────────────

  /// Read cached feed for instant cold-start rendering.
  Future<Option<List<Section<dynamic>>>> getCachedHomeFeed();

  /// Replace cache with a new feed snapshot (used by refresh).
  Future<Either<ProductFailure, Unit>> putCachedHomeFeed(
    List<Section<dynamic>> feed,
  );

  /// Optional helpers if you cache details/vendor/menu locally:
  Future<Option<ProductDetails>> getCachedProductDetails(ProductId id);
  Future<Either<ProductFailure, Unit>> putCachedProductDetails(
    ProductDetails details,
  );

  Future<Option<VendorDetails>> getCachedVendorDetails(VendorId id);
  Future<Either<ProductFailure, Unit>> putCachedVendorDetails(
    VendorDetails details,
  );

  /// Prefetch next-page hints for smoother scrolling (active-only prefetch strategy).
  Future<Either<ProductFailure, Unit>> prefetchSectionPage({
    required ViewMoreToken viewMoreToken,
    required Cursor nextCursor,
  });

  // ───────────────────────────── TELEMETRY (optional) ─────────────────────────────

  /// For ad/slot analytics (optional to implement).
  Future<Either<ProductFailure, Unit>> recordImpression({
    required String objectId, // productId/vendorId/adId
    required String type, // 'product' | 'vendor' | 'ad'
    required String slot, // e.g. 'home_lane_1'
  });

  Future<Either<ProductFailure, Unit>> recordClick({
    required String objectId,
    required String type,
    required String slot,
  });
}
