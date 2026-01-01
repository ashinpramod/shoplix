import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shoplix/bloc/product/product_bloc.dart';
import 'package:shoplix/bloc/wishlist/wishlist_bloc.dart';
import 'package:shoplix/bloc/cart/cart_bloc.dart';
import 'package:shoplix/controller/product_controller.dart';
import 'package:shoplix/views/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ProductBloc(ProductController())),
        BlocProvider(create: (_) => CartBloc()),
        BlocProvider(create: (_) => WishlistBloc()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Shoplix',
        theme: ThemeData(primarySwatch: Colors.deepOrange, useMaterial3: true),
        home: const SplashScreen(),
      ),
    );
  }
}
