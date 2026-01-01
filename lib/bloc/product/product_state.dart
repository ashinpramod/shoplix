import 'package:shoplix/models/product_model.dart';

abstract class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductLoaded extends ProductState {
  final List<Product> products;
  final bool isLoadingMore;

  ProductLoaded({
    required this.products,
    this.isLoadingMore = false,
  });
}
class ProductError extends ProductState {
  final String message;

  ProductError(this.message);
}
