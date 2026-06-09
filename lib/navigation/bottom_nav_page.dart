import 'package:app_1/counters/laxmi_assigment.dart';
import 'package:flutter/material.dart';

class BottomNavExample extends StatefulWidget {
  const BottomNavExample({super.key});

  @override
  State<BottomNavExample> createState() => _BottomNavExampleState();
}

class _BottomNavExampleState extends State<BottomNavExample> {
  int selectedIndex = 0;

  final List<Widget> screens = [
    //page 1
    Container(
      color: Colors.yellow,
      child: Center(child: Text('Page 1')),
    ),

    laxmi_counter(),

    //page 2
    Container(
      color: Colors.redAccent,
      child: Center(child: Text('Page 2')),
    ),

    //page 3
    Container(
      color: Colors.blueAccent,
      child: Center(child: Text('Page 3')),
    ),
  ];

  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: screens[selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: onItemTapped,

        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          // BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),

          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Students"),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Profile"),
        ],
      ),
    );
  }
}
