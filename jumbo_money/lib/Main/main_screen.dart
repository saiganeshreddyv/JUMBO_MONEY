import 'package:flutter/material.dart';
import 'package:jumbo_money/Home/home.dart';
import 'package:jumbo_money/Products/products.dart';
import 'package:jumbo_money/Leads/leads.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final List<Widget> _screens = const [
    HomePageScreen(),
    ProductsSection(),
    LeadsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],

      bottomNavigationBar: Container(
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _currentIndex,
          selectedItemColor: Color(0xFF6664F6),
          unselectedItemColor: Colors.grey,
          backgroundColor: Color(0xFF18233C),
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home, color: Colors.white),
              activeIcon: Icon(Icons.home, color: Color(0xFF6664F6)),
              label: "Home",
              backgroundColor: Color(0xFF18233C),
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.grid_view),
              label: "Products",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Leads"),
          ],
        ),
      ),
    );
  }
}
