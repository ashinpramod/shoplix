import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/product_model.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartState([])) {
    on<AddToCart>(_addToCart);
    on<RemoveFromCart>(_removeFromCart);
    on<IncreaseQuantity>(_increaseQty);
    on<DecreaseQuantity>(_decreaseQty);
  }

  void _addToCart(AddToCart event, Emitter<CartState> emit) {
    final items = List<Product>.from(state.items);

    final index = items.indexWhere((p) => p.id == event.product.id);

    if (index >= 0) {
      items[index].quantity++;
    } else {
      items.add(event.product);
    }

    emit(CartState(items));
  }

  void _removeFromCart(RemoveFromCart event, Emitter<CartState> emit) {
    final items = List<Product>.from(state.items)
      ..removeWhere((p) => p.id == event.product.id);

    emit(CartState(items));
  }

  void _increaseQty(IncreaseQuantity event, Emitter<CartState> emit) {
    final items = List<Product>.from(state.items);
    final index = items.indexWhere((p) => p.id == event.product.id);

    if (index != -1) items[index].quantity++;

    emit(CartState(items));
  }

  void _decreaseQty(DecreaseQuantity event, Emitter<CartState> emit) {
    final items = List<Product>.from(state.items);
    final index = items.indexWhere((p) => p.id == event.product.id);

    if (index != -1 && items[index].quantity > 1) {
      items[index].quantity--;
    }

    emit(CartState(items));
  }
}
