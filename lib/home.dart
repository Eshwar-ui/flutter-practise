// import 'dart:ffi' hide Size;

import 'package:app_1/counters/joseph_assingment.dart';
import 'package:app_1/counters/laxmi_assigment.dart';
import 'package:app_1/navigation/bottom_nav_page.dart';
import 'package:app_1/navigation/tabbar_nav_page.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            profile_tile(
              name: "laxmi",
              ontap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => laxmi_counter()),
                );
              },
            ),
            profile_tile(
              name: "joseph",
              ontap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => joseph_counter()),
                );
              },
            ),
            profile_tile(name: "praveen", ontap: () {}),
            profile_tile(name: "ravi", ontap: () {}),
            profile_tile(name: "arvind", ontap: () {}),
            profile_tile(name: "saiteja", ontap: () {}),
            SizedBox(height: 10),
            Divider(),
            SizedBox(height: 10),
            ElevatedButton(
              style: ButtonStyle(
                fixedSize: WidgetStatePropertyAll(
                  Size(MediaQuery.of(context).size.width - 32, 50),
                ),
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                backgroundColor: WidgetStatePropertyAll(Colors.black),
                foregroundColor: WidgetStatePropertyAll(Colors.white),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => BottomNavExample()),
                );
              },
              child: Text("Bottom Nav Bar"),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              style: ButtonStyle(
                fixedSize: WidgetStatePropertyAll(
                  Size(MediaQuery.of(context).size.width - 32, 50),
                ),
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                backgroundColor: WidgetStatePropertyAll(Colors.black),
                foregroundColor: WidgetStatePropertyAll(Colors.white),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TabBarExample()),
                );
              },
              child: Text("Tab Bar"),
            ),
          ],
        ),
      ),
    );
  }
}

class profile_tile extends StatelessWidget {
  final String name;
  final VoidCallback ontap;

  const profile_tile({super.key, required this.name, required this.ontap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
      onTap: ontap,
      leading: CircleAvatar(
        backgroundColor: Colors.deepPurple.shade100,
        child: Text(
          name[0].toUpperCase(),
          style: const TextStyle(
            color: Colors.deepPurple,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      title: Text(
        name.toUpperCase(),
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
      subtitle: const Text("Tap to open assignment"),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
    );
  }
}
