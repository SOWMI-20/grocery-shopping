import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocery_app/bloc/cart/cart_event.dart';
import 'package:grocery_app/bloc/cart/cart_state.dart';
import 'package:grocery_app/data/models/cart_model.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartState.initial()) {
    on<AddtoCart>(_onAdd);
    on<RemoveFromCart>(_onRemove);
    on<IncrementQuantity>(_onIncrement);
    on<DecrementQuantity>(_onDecrement);
  }

  void _onAdd(AddtoCart event, Emitter<CartState> emit) {
    final index = state.items.indexWhere(
      (item) => item.product.name == event.product.name,
    );

    if (index != -1) {
      final updatedItems = List<CartItem>.from(state.items);
      final existingItem = updatedItems[index];

      updatedItems[index] = existingItem.copyWith(
        quantity: existingItem.quantity + 1,
      );

      emit(CartState(items: updatedItems));
    } else {
      emit(
        CartState(
          items: [
            ...state.items,
            CartItem(product: event.product, quantity: 1),
          ],
        ),
      );
    }
  }

  void _onRemove(RemoveFromCart event, Emitter<CartState> emit) {
    emit(
      CartState(
        items: state.items.where((e) => e.product != event.product).toList(),
      ),
    );
  }

  void _onIncrement(IncrementQuantity event, Emitter<CartState> emit) {
    final updated = state.items.map((item) {
      if (item.product == event.item.product) {
        return item.copyWith(quantity: item.quantity + 1);
      }
      return item;
    }).toList();

    emit(CartState(items: updated));
  }

  void _onDecrement(DecrementQuantity event, Emitter<CartState> emit) {
    final updated = state.items.map((item) {
      if (item.product == event.item.product && item.quantity > 1) {
        return item.copyWith(quantity: item.quantity - 1);
      }
      return item;
    }).toList();

    emit(CartState(items: updated));
  }
}
