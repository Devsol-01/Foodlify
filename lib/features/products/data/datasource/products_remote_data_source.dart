import 'package:injectable/injectable.dart';

import '../../../../core/network/api_client.dart';
import '../../domain/entities/product_enitites.dart';
import '../../domain/entities/product_type_entities.dart';
import '../../domain/entities/product_value_objects.dart';

/// Contract: remote (HTTP) calls only. Throw exceptions on failure.
/// Repository will map exceptions -> ProductFailure.
abstract class ProductsRemoteDataSource {
  /// Home feed (server decides sections; optionally by collection & geo)
  Future<List<Section<dynamic>>> fetchHomeFeed({
    String? collection,
    String? geoHashOrCity,
  });

  /// One “view more” lane page (cursor for pagination)
  Future<Section<dynamic>> fetchSectionPage({
    required String viewMoreToken,
    String? cursor,
  });

  /// Search products
  Future<List<ProductSummary>> searchProducts({
    required String query,
    String? collection,
    int limit = 20,
  });

  /// Product details
  Future<ProductDetails> fetchProductDetails(ProductId id);

  /// Favorite toggle (usually returns 204/200)
  Future<void> setFavorite({
    required ProductId productId,
    required bool setTo,
  });

// (optional) If you later add vendors/ads:
// Future<VendorDetails> fetchVendorDetails(VendorId id);
// Future<List<AdCard>> fetchLocationAds({required String geoHashOrCity});
}

@LazySingleton(as: ProductsRemoteDataSource)
class ProductsRemoteDataSourceImpl implements ProductsRemoteDataSource {
  final ApiClient _api;
  const ProductsRemoteDataSourceImpl(this._api);

  @override
  Future<List<Section<dynamic>>> fetchHomeFeed({
    String? collection,
    String? geoHashOrCity,
  }) async {
    final res = await _api.get(
      '/feed/home',
      query: {
        if (collection != null) 'collection': collection,
        if (geoHashOrCity != null) 'geo': geoHashOrCity,
      },
    );
    // TODO: map res.data -> List<Section<dynamic>> via DTOs
    throw UnimplementedError('Map JSON -> Domain Sections');
  }

  @override
  Future<Section<dynamic>> fetchSectionPage({
    required String viewMoreToken,
    String? cursor,
  }) async {
    final res = await _api.get(
      '/feed/section',
      query: {
        'token': viewMoreToken,
        if (cursor != null) 'cursor': cursor,
      },
    );
    // TODO: map res.data -> Section<dynamic>
    throw UnimplementedError('Map JSON -> Section<dynamic>');
  }

  @override
  Future<List<ProductSummary>> searchProducts({
    required String query,
    String? collection,
    int limit = 20,
  }) async {
    final res = await _api.get(
      '/search/products',
      query: {
        'q': query,
        if (collection != null) 'collection': collection,
        'limit': '$limit',
      },
    );
    // TODO: map res.data -> List<ProductSummary>
    throw UnimplementedError('Map JSON -> List<ProductSummary>');
  }

  @override
  Future<ProductDetails> fetchProductDetails(ProductId id) async {
    final res = await _api.get('/products/${id.getOrCrash()}');
    // TODO: map res.data -> ProductDetails
    throw UnimplementedError('Map JSON -> ProductDetails');
  }

  @override
  Future<void> setFavorite({
    required ProductId productId,
    required bool setTo,
  }) async {
    // Some APIs use PUT/DELETE, others a POST toggle. Adjust as needed.
    await _api.post(
      '/products/${productId.getOrCrash()}/favorite',
      body: {'setTo': setTo},
    );
    // If API returns body, you can parse here—but typically 204/200 is enough.
  }
}