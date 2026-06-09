import 'package:flutter/material.dart';

class joseph_counter extends StatefulWidget {
  const joseph_counter({super.key});

  @override
  State<joseph_counter> createState() => _joseph_counterState();
}

class _joseph_counterState extends State<joseph_counter> {
  int num = 0;
  void a() {
    setState(() {
      num++;
    });
  }

  void b() {
    setState(() {
      num--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: Text(" home 01")),
      body: Center(
        child: Row(
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("back"),
            ),
            ElevatedButton(onPressed: b, child: Icon(Icons.minimize)),
            Text(num.toString()),
            ElevatedButton(onPressed: a, child: Icon(Icons.add)),
          ],
        ),
      ),
    );
  }
}
