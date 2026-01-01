import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shoplix/bloc/product/product_event.dart';
import 'package:shoplix/bloc/product/product_state.dart';
import 'package:shoplix/controller/product_controller.dart';
import 'package:shoplix/models/product_model.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductController controller;

  int _page = 1;
  List<Product> _allProducts = [];
  List<Product> _filteredProducts = [];

  ProductBloc(this.controller) : super(ProductInitial()) {
    on<FetchProducts>(_onFetchProducts);
    on<SearchProducts>(_onSearchProducts);
  }

  Future<void> _onFetchProducts(
    FetchProducts event,
    Emitter<ProductState> emit,
  ) async {
    try {
      if (!event.loadMore) {
        emit(ProductLoading());
        _page = 1;
      }

      final products = await controller.getProducts(page: _page);

      if (event.loadMore) {
        _allProducts.addAll(products);
      } else {
        _allProducts = products;
      }

      _filteredProducts = _allProducts;

      _page++;

      emit(ProductLoaded(products: _filteredProducts));
    } catch (e) {
      emit(ProductError("Failed to load products"));
    }
  }

  void _onSearchProducts(SearchProducts event, Emitter<ProductState> emit) {
    if (event.query.isEmpty) {
      emit(ProductLoaded(products: _allProducts));
    } else {
      final results = _allProducts
          .where(
            (p) => p.title.toLowerCase().contains(event.query.toLowerCase()),
          )
          .toList();

      emit(ProductLoaded(products: results));
    }
  }
}
