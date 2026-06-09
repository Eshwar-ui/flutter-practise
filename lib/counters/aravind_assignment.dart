import 'package:flutter/material.dart';

class aravind_counter extends StatefulWidget {
  const aravind_counter({super.key});

  @override
  State<aravind_counter> createState() => counter_app();
}

class counter_app extends State<aravind_counter> {
  int num = 0;
  void increment() {
    setState(() {
      num++;
    });
  }

  void decrement() {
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
          "Counter app",
          style: TextStyle(color: const Color(0xFFE7F126), fontSize: 25),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: decrement,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFDCBC1D),
                shape: CircleBorder(),
                padding: EdgeInsets.all(15),
              ),
              child: Icon(Icons.minimize),
            ),
            Text(num.toString()),
            ElevatedButton(
              onPressed: increment,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFDCBC1D),
                shape: CircleBorder(),
                padding: EdgeInsets.all(15),
              ),
              child: Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}
