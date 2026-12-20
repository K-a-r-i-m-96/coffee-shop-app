import 'package:flutter/material.dart';
import 'package:flutter_task_7/models/coffee_model.dart';
import 'package:flutter_task_7/views/cart_view.dart';
import 'package:flutter_task_7/widgets/home_content.dart';
import 'package:flutter_task_7/widgets/nav_bar.dart';

class HomeView extends StatefulWidget {
  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int selectedIndex = 0;

  List<CoffeeModel> cartItems = [];
  void addToCart(CoffeeModel coffee) {
    setState(() {
      cartItems.add(coffee);
    });
  }

  List<CoffeeModel> coffeeItems = [
    CoffeeModel(
      coffeeImage: 'assets/images/arabica.png',
      coffeeName: 'Arabica',
      coffeeprice: 18,
    ),
    CoffeeModel(
      coffeeImage: 'assets/images/robusta.png',
      coffeeName: 'Robusta',
      coffeeprice: 20,
    ),
    CoffeeModel(
      coffeeImage: 'assets/images/excelsa.png',
      coffeeName: 'Excelsa',
      coffeeprice: 18,
    ),
    CoffeeModel(
      coffeeImage: 'assets/images/liberica.png',
      coffeeName: 'Liberica',
      coffeeprice: 18,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final page = [
      HomeContent(coffeeItems: coffeeItems, addToCart: addToCart),
      CartView(coffeeCartView: cartItems),
    ];
    return Scaffold(
      backgroundColor: Color(0xff543a20),
      body: IndexedStack(index: selectedIndex, children: page),
      bottomNavigationBar: NavBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }
}
