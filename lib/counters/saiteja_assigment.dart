import 'package:flutter/material.dart';

class saiteja_counter extends StatefulWidget {
  const saiteja_counter({super.key});

  @override
  State<saiteja_counter> createState() => _saiteja_counterState();
}

class _saiteja_counterState extends State<saiteja_counter> {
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
      appBar: AppBar(title: Text("Counter app")),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: decrement,
              child: Container(
                height: 40,
                width: 40,
                color: Colors.amberAccent,
                child: Icon(Icons.remove),
              ),
            ),
            SizedBox(width: 50),
            Text(num.toString(), style: TextStyle(fontSize: 24)),
            SizedBox(width: 50),
            GestureDetector(
              onTap: increment,
              child: Container(
                height: 40,
                width: 40,
                color: Colors.amberAccent,
                child: Icon(Icons.add),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
