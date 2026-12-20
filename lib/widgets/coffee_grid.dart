import 'package:flutter/material.dart';
import 'package:flutter_task_7/models/coffee_model.dart';
import 'package:flutter_task_7/widgets/coffee_item.dart';

class CoffeeGrid extends StatelessWidget {
  final Function(CoffeeModel) addToCart;
  final List<CoffeeModel> itemsGrid;
  CoffeeGrid({required this.itemsGrid, required this.addToCart});
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        mainAxisExtent: 179,
        crossAxisSpacing: 18,
        mainAxisSpacing: 18,
        crossAxisCount: 2,
      ),
      itemBuilder: (context, index) => CoffeeItem(
        item: itemsGrid[index],
        addToCart: () => addToCart(itemsGrid[index]),
      ),
      itemCount: itemsGrid.length,
    );
  }
}
