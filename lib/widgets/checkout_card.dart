import 'package:flutter/material.dart';

class CheckOutCard extends StatelessWidget {
  const CheckOutCard({required this.subTotal});
  final int subTotal;
  @override
  Widget build(BuildContext context) {
    int shipping = 6;
    int total = subTotal + shipping;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: 350,
        height: 164,
        decoration: BoxDecoration(
          color: Color(0xffce9760),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.only(left: 18),
              child: Row(
                children: [
                  SizedBox(
                    width: 218,
                    height: 40,
                    child: TextField(
                      textAlignVertical: TextAlignVertical.center,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.zero,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10),
                            bottomLeft: Radius.circular(10),
                          ),
                        ),
                        hintText: 'Enter Coupon Code Here',
                        hintStyle: TextStyle(fontSize: 12),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: 100,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Color(0xff543a20),
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(10),
                          bottomRight: Radius.circular(10),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'Apply',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 19),
            Padding(
              padding: const EdgeInsets.only(left: 21, bottom: 9),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Sub-total',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 23),
                    child: Text('\$$subTotal'),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 21, bottom: 9),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Shipping',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 23),
                    child: Text('\$6'),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 21),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Total',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 23),
                    child: Text('\$$total'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
