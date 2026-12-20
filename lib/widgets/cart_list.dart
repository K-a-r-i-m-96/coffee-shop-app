import 'package:flutter/material.dart';
import 'package:flutter_task_7/models/coffee_model.dart';
import 'package:flutter_task_7/widgets/cart_item.dart';

class CartList extends StatelessWidget {
  final List<CoffeeModel> coffeeCartList;
  const CartList({super.key, required this.coffeeCartList});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (context, index) =>
          CartItem(coffeeCartItem: coffeeCartList[index]),
      itemCount: coffeeCartList.length,
    );
  }
}
