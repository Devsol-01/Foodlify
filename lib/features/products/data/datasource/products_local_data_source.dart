// lib/features/products/data/datasources/products_local_data_source.dart
import 'dart:convert';
import 'package:injectable/injectable.dart';

import '../../../../core/storage/key_value_store.dart';
import '../../domain/entities/product_enitites.dart';
import '../../domain/entities/product_type_entities.dart';
import '../../domain/entities/product_value_objects.dart';

/// Contract: local cache & MRU search only. Throw exceptions on storage errors.
/// Repository decides how to map exceptions -> ProductFailure.
abstract class ProductsLocalDataSource {
  // Home feed cache
  Future<void> saveHomeFeed(List<Section<dynamic>> feed);
  Future<List<Section<dynamic>>?> readHomeFeed();
  Future<void> clearHomeFeed();

  // Product details cache (by id)
  Future<void> saveProductDetails(ProductDetails details);
  Future<ProductDetails?> readProductDetails(ProductId id);

  // Favorite snapshot (optional local mirror)
  Future<void> writeFavorite(ProductId id, bool isFavorite);
  Future<bool?> readFavorite(ProductId id);

  // Recent searches (MRU)
  Future<void> appendRecentSearch(String query, {int cap = 10});
  Future<List<String>> readRecentSearches({int cap = 10});
  Future<void> clearRecentSearches();
}

@LazySingleton(as: ProductsLocalDataSource)
class ProductsLocalDataSourceImpl implements ProductsLocalDataSource {
  static const _kHomeFeed = 'products_home_feed_v1';
  static const _kDetailsPrefix = 'product_details_';
  static const _kFavPrefix = 'product_fav_';
  static const _kRecentSearch = 'recent_searches_v1';

  final KeyValueStore _store;
  const ProductsLocalDataSourceImpl(this._store);

  // ────────────────────────────────────────────────────────────────────────────
  // FEED
  // ────────────────────────────────────────────────────────────────────────────
  @override
  Future<void> saveHomeFeed(List<Section<dynamic>> feed) async {
    // TODO: convert to DTO list -> json
    final json = jsonEncode({'_TODO': 'serialize sections list'});
    await _store.write(_kHomeFeed, json);
  }

  @override
  Future<List<Section<dynamic>>?> readHomeFeed() async {
    final raw = await _store.read(_kHomeFeed);
    if (raw == null) return null;
    final map = jsonDecode(raw) as Map<String, dynamic>;
    // TODO: parse JSON -> DTOs -> Domain
    return null;
  }

  @override
  Future<void> clearHomeFeed() => _store.remove(_kHomeFeed);

  // ────────────────────────────────────────────────────────────────────────────
  // DETAILS
  // ────────────────────────────────────────────────────────────────────────────
  @override
  Future<void> saveProductDetails(ProductDetails details) async {
    // TODO: toJson() via DTO
    final key = '$_kDetailsPrefix${details.base}';
    final json = jsonEncode({'_TODO': 'serialize ProductDetails'});
    await _store.write(key, json);
  }

  @override
  Future<ProductDetails?> readProductDetails(ProductId id) async {
    final key = '$_kDetailsPrefix${id.getOrCrash()}';
    final raw = await _store.read(key);
    if (raw == null) return null;
    final map = jsonDecode(raw) as Map<String, dynamic>;
    // TODO: fromJson via DTO -> Domain
    return null;
  }

  // ────────────────────────────────────────────────────────────────────────────
  // FAVORITES (local mirror)
  // ────────────────────────────────────────────────────────────────────────────
  @override
  Future<void> writeFavorite(ProductId id, bool isFavorite) {
    final key = '$_kFavPrefix${id.getOrCrash()}';
    return _store.write(key, isFavorite ? '1' : '0');
  }

  @override
  Future<bool?> readFavorite(ProductId id) async {
    final key = '$_kFavPrefix${id.getOrCrash()}';
    final raw = await _store.read(key);
    if (raw == null) return null;
    return raw == '1';
  }

  // ────────────────────────────────────────────────────────────────────────────
  // RECENT SEARCHES (MRU)
  // ────────────────────────────────────────────────────────────────────────────
  @override
  Future<void> appendRecentSearch(String query, {int cap = 10}) async {
    final list = await readRecentSearches(cap: cap);
    // Move to front / dedupe
    final next = <String>[query, ...list.where((q) => q != query)];
    if (next.length > cap) next.length = cap;
    await _store.write(_kRecentSearch, jsonEncode(next));
  }

  @override
  Future<List<String>> readRecentSearches({int cap = 10}) async {
    final raw = await _store.read(_kRecentSearch);
    if (raw == null) return <String>[];
    final list = (jsonDecode(raw) as List).cast<String>();
    return list.take(cap).toList(growable: false);
  }

  @override
  Future<void> clearRecentSearches() => _store.remove(_kRecentSearch);
}
