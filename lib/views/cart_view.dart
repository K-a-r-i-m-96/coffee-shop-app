import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_task_7/models/coffee_model.dart';
import 'package:flutter_task_7/views/home_view.dart';
import 'package:flutter_task_7/widgets/cart_list.dart';
import 'package:flutter_task_7/widgets/checkout_card.dart';

class CartView extends StatefulWidget {
  const CartView({super.key, required this.coffeeCartView});
  final List<CoffeeModel> coffeeCartView;
  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  @override
  Widget build(BuildContext context) {
    int subTotal = 0;
    for (var item in widget.coffeeCartView) {
      subTotal += item.coffeeprice;
    }
    return Scaffold(
      backgroundColor: Color(0xff543a20),
      body: Padding(
        padding: const EdgeInsets.only(top: 65),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomeView()),
                    );
                  },
                  icon: Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                Text(
                  'Cart',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SvgPicture.asset('assets/icons/notification.svg'),
              ],
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text(
                'My Order',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 35),
            SizedBox(
              height: 340,
              child: CartList(coffeeCartList: widget.coffeeCartView),
            ),
            SizedBox(height: 8),
            CheckOutCard(subTotal: subTotal),
            SizedBox(height: 18),
            Center(
              child: Text(
                'Finalize Order',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
