import 'package:flutter/material.dart';

class laxmi_counter extends StatefulWidget {
  const laxmi_counter({super.key});

  @override
  State<laxmi_counter> createState() => _laxmi_counterState();
}

class _laxmi_counterState extends State<laxmi_counter> {
  int count = 0;
  void increment() {
    setState(() {
      count = count + 1;
    });
  }

  void decrement() {
    setState(() {
      count = count - 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("counterapp"), centerTitle: true),
      body: Center(
        child: Row(
          children: [
            ElevatedButton(onPressed: decrement, child: Text("-")),
            SizedBox(width: 10),

            Text(count.toString(), style: TextStyle(fontSize: 30)),

            SizedBox(width: 20),

            ElevatedButton(onPressed: increment, child: Text("+")),
          ],
        ),
      ),
    );
  }
}
