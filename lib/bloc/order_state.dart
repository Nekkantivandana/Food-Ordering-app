import 'package:equatable/equatable.dart';
import '../models/food_item.dart';

class OrderState extends Equatable {
  final List<FoodItem> cart;
  final bool orderPlaced;
  final String? error;

  const OrderState({this.cart = const [], this.orderPlaced = false, this.error});

  OrderState copyWith({List<FoodItem>? cart, bool? orderPlaced, String? error}) {
    return OrderState(
      cart: cart ?? this.cart,
      orderPlaced: orderPlaced ?? this.orderPlaced,
      error: error,
    );
  }

  @override
  List<Object?> get props => [cart, orderPlaced, error];
}
