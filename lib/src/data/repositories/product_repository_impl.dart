import '../../domain/entities/product_entity.dart';

class ProductRepositoryImpl {
  List<ProductEntity> getProducts() {
    return const [
      ProductEntity(id: 1, name: 'Mouse Inalámbrico', price: 19.99),
      ProductEntity(id: 2, name: 'Teclado Mecánico', price: 49.99),
      ProductEntity(id: 3, name: 'Laptop Full HD', price: 1299.99),
    ];
  }
}
