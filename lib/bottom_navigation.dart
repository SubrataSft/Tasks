import 'package:flutter/material.dart';
import 'package:tasks/home_screen.dart';
import 'package:tasks/notificaton_screen.dart';
import 'package:tasks/profile.dart';


class BottomNavBarScreen extends StatefulWidget {
  const BottomNavBarScreen({super.key});

  @override
  State<BottomNavBarScreen> createState() => _BottomNavBarScreenState();
}

class _BottomNavBarScreenState extends State<BottomNavBarScreen> {
  int selectedIndex = 0;
  List<Widget> _page = [HomeScreen(), NotificationScreen(), ProfileScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _page[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.brown,
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled, color: Colors.grey, size: 30),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.notifications,
              color: Colors.grey,
              size: 30,
            ),
            label: "Notification",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, color: Colors.grey, size: 30),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}