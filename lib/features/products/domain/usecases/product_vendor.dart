import 'package:dartz/dartz.dart';

// import '../entities/product_enitites.dart';
import '../entities/product_enitites.dart';
import '../entities/product_failure.dart';
import '../entities/product_value_objects.dart';
import '../repositories/i_products_repository.dart';

import '../entities/vendor_entities.dart';

class GetVendorDetails {
  final ProductsRepository repo;
  GetVendorDetails(this.repo);

  Future<Either<ProductFailure, VendorDetails>> call({
    required VendorId vendorId,
    String? geoHashOrCity,
  }) {
    return repo.getVendorDetails(
      vendorId: vendorId,
      geoHashOrCity: geoHashOrCity,
    );
  }
}

class GetVendorsNearby {
  final ProductsRepository repo;
  GetVendorsNearby(this.repo);

  Future<Either<ProductFailure, Section<VendorSummary>>> call({
    String? geoHashOrCity,
    String? collection,
    List<String> tags = const [],
    String? cursor,
    int pageSize = 20,
  }) {
    return repo.getVendorsNearby(
      geoHashOrCity: geoHashOrCity,
      collection: collection,
      tags: tags,
      cursor: cursor,
      pageSize: pageSize,
    );
  }
}

class GetVendorMenuCategories {
  final ProductsRepository repo;
  GetVendorMenuCategories(this.repo);

  Future<Either<ProductFailure, List<MenuCategory>>> call(VendorId vendorId) {
    return repo.getVendorMenuCategories(vendorId: vendorId);
  }
}

class GetVendorMenuPage {
  final ProductsRepository repo;
  GetVendorMenuPage(this.repo);

  Future<Either<ProductFailure, MenuSectionPage>> call({
    required VendorId vendorId,
    required String categoryId,
    String? cursor,
    int pageSize = 20,
  }) {
    return repo.getVendorMenuPage(
      vendorId: vendorId,
      categoryId: categoryId,
      cursor: cursor,
      pageSize: pageSize,
    );
  }
}
