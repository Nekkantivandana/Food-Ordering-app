import 'package:equatable/equatable.dart';
import '../models/food_item.dart';

abstract class OrderEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class AddToCart extends OrderEvent {
  final FoodItem item;
  AddToCart(this.item);

  @override
  List<Object?> get props => [item];
}

class RemoveFromCart extends OrderEvent {
  final FoodItem item;
  RemoveFromCart(this.item);

  @override
  List<Object?> get props => [item];
}

class PlaceOrder extends OrderEvent {}
