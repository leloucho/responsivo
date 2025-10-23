import '../entities/product_entity.dart';
import '../../data/repositories/product_repository_impl.dart';

class GetProductsUseCase {
  final ProductRepositoryImpl repository;

  GetProductsUseCase(this.repository);

  List<ProductEntity> execute() {
    return repository.getProducts();
  }
}
