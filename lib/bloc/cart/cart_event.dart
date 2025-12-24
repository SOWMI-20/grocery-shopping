import 'package:grocery_app/data/models/cart_model.dart';
import 'package:grocery_app/data/models/product_model.dart';

abstract class CartEvent {}

class AddtoCart extends CartEvent {
  final Product product;
  AddtoCart(this.product);
}

class RemoveFromCart extends CartEvent {
  final Product product;
  RemoveFromCart(this.product);
}

class IncrementQuantity extends CartEvent {
  final CartItem item;
  IncrementQuantity(this.item);
}

class DecrementQuantity extends CartEvent {
  final CartItem item;
  DecrementQuantity(this.item);
}
