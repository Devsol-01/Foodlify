import 'package:dartz/dartz.dart';
import '../../../dashboard/domain/entities/section.dart';
import '../entities/product_enitites.dart';
import '../entities/product_failure.dart';
import '../repositories/i_products_repository.dart';

class GetCachedHomeFeed {
  final ProductsRepository repo;
  GetCachedHomeFeed(this.repo);

  Future<Option<List<Section<dynamic>>>> call() {
    return repo.getCachedHomeFeed();
  }
}

class PutCachedHomeFeed {
  final ProductsRepository repo;
  PutCachedHomeFeed(this.repo);

  Future<Either<ProductFailure, Unit>> call(List<Section<dynamic>> feed) {
    return repo.putCachedHomeFeed(feed);
  }
}
