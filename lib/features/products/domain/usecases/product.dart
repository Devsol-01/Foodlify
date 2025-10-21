import 'package:dartz/dartz.dart';

import '../entities/product_failure.dart';
import '../entities/product_type_entities.dart';
import '../entities/product_value_objects.dart';
import '../repositories/i_products_repository.dart';

class GetProductDetails {
  final ProductsRepository repo;
  GetProductDetails(this.repo);

  Future<Either<ProductFailure, ProductDetails>> call(ProductId id) {
    return repo.getProductDetails(id);
  }
}

class ToggleFavorite {
  final ProductsRepository repo;
  ToggleFavorite(this.repo);

  Future<Either<ProductFailure, Unit>> call({
    required ProductId productId,
    required bool setTo,
  }) {
    return repo.toggleFavorite(productId: productId, setTo: setTo);
  }
}
