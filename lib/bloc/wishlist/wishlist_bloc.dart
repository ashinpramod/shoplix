// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:shoplix/bloc/wishlist/wishlist_event.dart';
// import 'package:shoplix/bloc/wishlist/wishlist_state.dart';
// import 'package:shoplix/models/product_model.dart';

// class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
//   WishlistBloc() : super(WishlistState([])) {
//     on<ToggleWishlist>((event, emit) {
//       final list = List<Product>.from(state.wishlist);

//       if (list.contains(event.product)) {
//         list.remove(event.product);
//       } else {
//         list.add(event.product);
//       }

//       emit(WishlistState(list));
//     });
//   }
// }



import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/product_model.dart';
import 'wishlist_event.dart';
import 'wishlist_state.dart';

class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  WishlistBloc() : super(WishlistState([])) {
    on<ToggleWishlist>((event, emit) {
      final list = List<Product>.from(state.items);

      if (list.any((p) => p.id == event.product.id)) {
        list.removeWhere((p) => p.id == event.product.id);
      } else {
        list.add(event.product);
      }

      emit(WishlistState(list));
    });
  }
}
