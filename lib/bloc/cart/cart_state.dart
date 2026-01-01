import '../../models/product_model.dart';

class CartState {
  final List<Product> items;

  CartState(this.items);

  double get totalPrice =>
      items.fold(0, (sum, item) => sum + item.price * item.quantity);
}
