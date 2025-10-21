import 'package:dartz/dartz.dart';

import '../entities/product_failure.dart';
import '../entities/product_type_entities.dart';
import '../repositories/i_products_repository.dart';

class SearchProducts {
  final ProductsRepository repo;
  SearchProducts(this.repo);

  Future<Either<ProductFailure, List<ProductSummary>>> call({
    required String query,
    String? collection,
    List<String> tags = const [],
    int limit = 20,
  }) {
    return repo.searchProducts(
      query: query,
      collection: collection,
      tags: tags,
      limit: limit,
    );
  }
}

class SaveSearchQuery {
  final ProductsRepository repo;
  SaveSearchQuery(this.repo);

  Future<Either<ProductFailure, Unit>> call(String query) {
    return repo.saveSearchQuery(query);
  }
}

class GetRecentSearches {
  final ProductsRepository repo;
  GetRecentSearches(this.repo);

  Future<Either<ProductFailure, List<String>>> call({int max = 10}) {
    return repo.getRecentSearches(max: max);
  }
}
