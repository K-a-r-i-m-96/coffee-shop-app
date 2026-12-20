import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_task_7/models/coffee_model.dart';
import 'package:flutter_task_7/widgets/coffee_grid.dart';

class HomeContent extends StatelessWidget {
  final List<CoffeeModel> coffeeItems;
  final Function(CoffeeModel) addToCart;
  const HomeContent({
    super.key,
    required this.coffeeItems,
    required this.addToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 44),
      child: Column(
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Image.asset('assets/images/profile picture.png'),
            title: Text(
              'Shahzaib',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              'Good Morning!',
              style: TextStyle(
                color: Color(0xffE3E3E3),
                fontSize: 18,
                fontWeight: FontWeight.w400,
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset('assets/icons/search-line.svg'),
                SizedBox(width: 17),
                SvgPicture.asset('assets/icons/notification.svg'),
              ],
            ),
          ),
          SizedBox(height: 22),
          Container(
            width: 350,
            height: 146,
            decoration: BoxDecoration(
              color: Color(0xff8f673f),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Align(
                  alignment: AlignmentGeometry.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 23, left: 13),
                    child: Text(
                      'Get 20% Discount\nOn your First Order!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Image.asset('assets/images/coffee.png'),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
          Expanded(
            child: CoffeeGrid(itemsGrid: coffeeItems, addToCart: addToCart),
          ),
        ],
      ),
    );
  }
}
