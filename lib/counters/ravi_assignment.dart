import 'package:flutter/material.dart';

class ravi_counter extends StatefulWidget {
  const ravi_counter({super.key});

  @override
  State<ravi_counter> createState() => _ravi_counterState();
}

class _ravi_counterState extends State<ravi_counter> {
  int num = 0;
  void increment() {
    // ← + button function
    setState(() {
      num++;
    });
  }

  void decrement() {
    // ← - button function
    setState(() {
      num--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5DC),
      appBar: AppBar(
        title: Text(
          "Counter App",
          style: TextStyle(color: Colors.white, fontSize: 25),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        toolbarHeight: 100.0,
        elevation: 9.0,
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: decrement,
              child: Container(
                height: 40,
                width: 40,
                color: Colors.red,
                child: Icon(Icons.remove, color: Colors.white),
              ),
            ),
            SizedBox(width: 50),
            Text(num.toString(), style: TextStyle(fontSize: 40)),
            SizedBox(width: 50),
            GestureDetector(
              onTap: increment,
              child: Container(
                height: 40,
                width: 40,
                color: Colors.green,
                child: Icon(Icons.add, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
