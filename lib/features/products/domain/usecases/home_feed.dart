import 'package:dartz/dartz.dart';

import '../../../dashboard/domain/entities/section.dart';
import '../entities/product_enitites.dart';
import '../entities/product_failure.dart';
import '../repositories/i_products_repository.dart';

class GetHomeFeed {
  final ProductsRepository repo;
  GetHomeFeed(this.repo);

  Future<Either<ProductFailure, List<Section<dynamic>>>> call({
    String? collection,
    String? geoHashOrCity,
  }) {
    return repo.getHomeFeed(
      collection: collection,
      geoHashOrCity: geoHashOrCity,
    );
  }
}

class GetSectionPage {
  final ProductsRepository repo;
  GetSectionPage(this.repo);

  Future<Either<ProductFailure, Section<dynamic>>> call({
    required String viewMoreToken,
    String? cursor,
  }) {
    return repo.getSectionPage(viewMoreToken: viewMoreToken, cursor: cursor);
  }
}

class PrefetchSectionPage {
  final ProductsRepository repo;
  PrefetchSectionPage(this.repo);

  Future<Either<ProductFailure, Unit>> call({
    required String viewMoreToken,
    required String cursor,
  }) {
    return repo.prefetchSectionPage(
      viewMoreToken: viewMoreToken,
      nextCursor: cursor,
    );
  }
}
