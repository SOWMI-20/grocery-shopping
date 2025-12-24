import 'package:grocery_app/data/models/cart_model.dart';


class CartState {
  final List<CartItem> items;

  CartState({required this.items});

  factory CartState.initial() => CartState(items: []);
}
