import 'package:flutter_bloc/flutter_bloc.dart';
import 'order_event.dart';
import 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  OrderBloc() : super(const OrderState()) {
    on<AddToCart>((event, emit) {
      final updatedCart = List.of(state.cart)..add(event.item);
      emit(state.copyWith(cart: updatedCart, orderPlaced: false, error: null));
    });

    on<RemoveFromCart>((event, emit) {
      final updatedCart = List.of(state.cart)..remove(event.item);
      emit(state.copyWith(cart: updatedCart, orderPlaced: false, error: null));
    });

    on<PlaceOrder>((event, emit) {
      if (state.cart.isEmpty) {
        emit(state.copyWith(error: "Cart is empty! Please add items."));
      } else {
        emit(state.copyWith(orderPlaced: true, error: null));
      }
    });
  }
}
