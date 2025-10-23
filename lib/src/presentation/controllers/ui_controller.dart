import 'package:flutter/material.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/usecases/get_products_usecase.dart';
import '../../data/repositories/product_repository_impl.dart';

class UIController extends ChangeNotifier {
  final GetProductsUseCase _getProductsUseCase =
      GetProductsUseCase(ProductRepositoryImpl());

  List<ProductEntity> _products = [];
  List<ProductEntity> get products => _products;

  void loadProducts() {
    _products = _getProductsUseCase.execute();
    notifyListeners();
  }
}
