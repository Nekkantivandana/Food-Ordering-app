import 'package:flutter_test/flutter_test.dart';
import 'package:food_ordering_app/bloc/order_bloc.dart';
import 'package:food_ordering_app/bloc/order_event.dart';
import 'package:food_ordering_app/bloc/order_state.dart';
import 'package:food_ordering_app/models/food_item.dart';

void main() {
  group('OrderBloc Tests', () {
    late OrderBloc bloc;
    final pizza = FoodItem(id: 1, name: "Pizza", price: 199);

    setUp(() {
      bloc = OrderBloc();
    });

    test('initial state should be empty cart', () {
      expect(bloc.state, const OrderState());
    });

    test('Add item to cart', () {
      bloc.add(AddToCart(pizza));
      expectLater(
        bloc.stream,
        emits(predicate<OrderState>((state) => state.cart.contains(pizza))),
      );
    });

    test('Place order with empty cart shows error', () {
      bloc.add(PlaceOrder());
      expectLater(
        bloc.stream,
        emits(predicate<OrderState>((state) => state.error != null)),
      );
    });
  });
}
