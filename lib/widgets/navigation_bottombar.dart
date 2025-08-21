import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/categories_screen.dart';
import '../screens/cart_screen.dart';
import '../screens/account.dart';
import '../screens/my_order.dart';

class NavigationBtmBar extends StatefulWidget {
  const NavigationBtmBar({super.key});

  @override
  State<NavigationBtmBar> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<NavigationBtmBar> {
  int _currentIndex = 0;
  final List<Widget> _pages = const [
    HomeScreen(),
    CategoriesScreen(),
    AccountScreen(),
    CartScreen(),
    MyOrdersScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category_outlined),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle_outlined),
            label: 'Account',
          ),

          BottomNavigationBarItem(icon: Icon(Icons.trolley), label: 'Cart'),
        ],
      ),
    );
  }
}
