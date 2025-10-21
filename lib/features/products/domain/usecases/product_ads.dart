import 'package:dartz/dartz.dart';

import '../entities/product_enitites.dart';
import '../entities/product_failure.dart';
import '../repositories/i_products_repository.dart';

class GetAdPlacements {
  final ProductsRepository repo;
  GetAdPlacements(this.repo);

  Future<Either<ProductFailure, List<AdPlacement>>> call({
    required List<String> slots,
    String? geoHashOrCity,
    String? collection,
    List<String> tags = const [],
  }) {
    return repo.getAdPlacements(
      slots: slots,
      geoHashOrCity: geoHashOrCity,
      collection: collection,
      tags: tags,
    );
  }
}

class GetGroupedItems {
  final ProductsRepository repo;
  GetGroupedItems(this.repo);

  Future<Either<ProductFailure, List<GroupItem>>> call({
    String? geoHashOrCity,
    String? collection,
    List<String> tags = const [],
  }) {
    return repo.getGroupedItems(
      geoHashOrCity: geoHashOrCity,
      collection: collection,
      tags: tags,
    );
  }
}
