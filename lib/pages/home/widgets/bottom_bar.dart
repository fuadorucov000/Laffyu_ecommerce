import 'package:flutter/material.dart';
import 'package:laffyu_app/contants/appcolors.dart';

class BottomBar extends StatefulWidget {
  const BottomBar({super.key});

  @override
  State<BottomBar> createState() => _MainPageState();
}

class _MainPageState extends State<BottomBar> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: Color(Appcolors.whiteColor),
      currentIndex: _currentIndex,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.grey,

      onTap: (index) {
        setState(() {
          _currentIndex = index;
        });
      },

      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home,size: 24,),
          label: "Home",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.search, size: 24,),
          label: "Search",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_cart, size: 24,),
          label: "Cart",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person, size: 24,),
          label: "Profile",
        ),
      ],
    );
  }
}
