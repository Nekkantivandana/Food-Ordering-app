import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/order_bloc.dart';
import '../bloc/order_event.dart';
import '../bloc/order_state.dart';
import '../models/food_item.dart';
import '../widgets/food_card.dart';

class OrderScreen extends StatelessWidget {
  OrderScreen({super.key});

  final List<FoodItem> foodMenu = [
    FoodItem(id: 1, name: "Pizza", price: 199.0),
    FoodItem(id: 2, name: "Burger", price: 99.0),
    FoodItem(id: 3, name: "Pasta", price: 149.0),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Food Ordering App")),
      body: BlocConsumer<OrderBloc, OrderState>(
        listener: (context, state) {
          if (state.orderPlaced) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Order placed successfully!")),
            );
          }
          if (state.error != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error!)),
            );
          }
        },
        builder: (context, state) {
          return Column(
            children: [
              Expanded(
                child: ListView(
                  children: foodMenu.map((item) {
                    return FoodCard(
                      item: item,
                      onAdd: () => context.read<OrderBloc>().add(AddToCart(item)),
                    );
                  }).toList(),
                ),
              ),
              Divider(),
              Text("Cart: ${state.cart.length} items"),
              ElevatedButton(
                onPressed: () {
                  context.read<OrderBloc>().add(PlaceOrder());
                },
                child: const Text("Place Order"),
              ),
            ],
          );
        },
      ),
    );
  }
}
