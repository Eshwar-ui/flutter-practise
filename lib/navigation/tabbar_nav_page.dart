import 'package:app_1/counters/laxmi_assigment.dart';
import 'package:flutter/material.dart';

class TabBarExample extends StatelessWidget {
  const TabBarExample({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4, // number of tabs
      child: Scaffold(
        appBar: AppBar(
          title: const Text("TabBar Example"),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,

          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.people), text: "Students"),
              Tab(icon: Icon(Icons.assignment), text: "Tasks"),
              Tab(icon: Icon(Icons.person), text: "Profile"),
              Tab(icon: Icon(Icons.person), text: "Profile"),
            ],
          ),
        ),

        body: TabBarView(
          children: [
            //page 1
            Container(
              color: Colors.yellow,
              child: Center(child: Text('Page 1')),
            ),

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
            laxmi_counter(),
          ],
        ),
      ),
    );
  }
}
