import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class NavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onDestinationSelected;

  const NavBar({
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      indicatorColor: Color(0xff543a20),
      selectedIndex: selectedIndex,
      onDestinationSelected: onDestinationSelected,
      height: 75,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
      backgroundColor: Color(0xffce9760),
      destinations: [
        NavigationDestination(
          icon: SvgPicture.asset('assets/icons/home.svg'),
          label: '',
          selectedIcon: SvgPicture.asset(
            'assets/icons/home.svg',
            color: Colors.white,
          ),
        ),
        NavigationDestination(
          icon: SvgPicture.asset('assets/icons/cart.svg'),
          label: '',
          selectedIcon: SvgPicture.asset(
            'assets/icons/cart.svg',
            color: Colors.white,
          ),
        ),
        NavigationDestination(
          icon: SvgPicture.asset('assets/icons/heart.svg'),
          label: '',
          selectedIcon: SvgPicture.asset(
            'assets/icons/heart.svg',
            color: Colors.white,
          ),
        ),
        NavigationDestination(
          icon: SvgPicture.asset('assets/icons/user.svg'),
          label: '',
          selectedIcon: SvgPicture.asset(
            'assets/icons/user.svg',
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
