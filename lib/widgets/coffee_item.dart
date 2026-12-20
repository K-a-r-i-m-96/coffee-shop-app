import 'package:flutter/material.dart';
import 'package:flutter_task_7/models/coffee_model.dart';

class CoffeeItem extends StatelessWidget {
 final VoidCallback addToCart;
  CoffeeItem({required this.item, required this.addToCart});
  final CoffeeModel item;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xffce9760),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 9, right: 7, top: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(child: Image.asset(item.coffeeImage, fit: BoxFit.cover)),
            Row(
              children: [
                Expanded(
                  child: Text(
                    item.coffeeName,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Text(
                  '\$${item.coffeeprice}',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Lorem ipsum dolor sit\namet cons ',
                  style: TextStyle(fontSize: 9),
                ),
                GestureDetector(
                  onTap: addToCart,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: const Color(0xFF543A27),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.add_shopping_cart_sharp,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
