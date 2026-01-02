import 'package:ecommerceapp/views/home_screen.dart';
import 'package:flutter/material.dart';

class CustomNavBarScreen extends StatefulWidget {
  const CustomNavBarScreen({super.key});

  @override
  State<CustomNavBarScreen> createState() => _CustomNavBarScreenState();
}

class _CustomNavBarScreenState extends State<CustomNavBarScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    Center(child: Text("Wishlist")),
    Center(child: Text("Cart")),
    Center(child: Text("Orders")),
    Center(child: Text("Profile")),
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  Widget navIcon(String path, int index) {
    return IconButton(
      onPressed: () => _onItemTapped(index),
      icon: Image.asset(
        path,
        height: 24,
        width: 24,
        color: _selectedIndex == index
            ? const Color(0xFFFF4665)
            : Colors.pink[300],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],

      /// FLOATING ACTION BUTTON
      floatingActionButton: Container(
        margin: const EdgeInsets.only(top: 12),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.pink.withOpacity(0.45),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: FloatingActionButton(
          backgroundColor: const Color(0xFFFF4665),
          elevation: 0,
          shape: const CircleBorder(),
          onPressed: () => _onItemTapped(2),
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      /// BOTTOM APP BAR
      bottomNavigationBar: BottomAppBar(
        color: const Color(0xFFFFE4EC),
        shape: const CircularNotchedRectangle(),
        notchMargin: 10,
        elevation: 12,
        child: SizedBox(
          height: 70,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [

              /// LEFT ICONS
              navIcon('assets/nav_icons/home.png', 0),
              navIcon('assets/nav_icons/calendar.png', 1),

              const SizedBox(width: 48),

              /// RIGHT ICONS
              navIcon('assets/nav_icons/document-text.png', 3),
              navIcon('assets/nav_icons/profile-2user.png', 4),
            ],
          ),
        ),
      ),
    );
  }
}
