// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final TextEditingController controller = TextEditingController();

  void addValue(String value) {
    setState(() {
      if (controller.text == "Error") {
        controller.clear();
      }

      controller.text += value;
    });
  }

  void clearValue() {
    setState(() {
      controller.clear();
    });
  }

  void deleteLastValue() {
    if (controller.text.isNotEmpty) {
      setState(() {
        controller.text = controller.text.substring(
          0,
          controller.text.length - 1,
        );
      });
    }
  }

  void result() {
    setState(() {
      try {
        String expressionText = controller.text;

        if (expressionText.isEmpty) {
          controller.text = "0";
          return;
        }
        
        Parser parser = Parser();
        Expression expression = parser.parse(expressionText);

        ContextModel contextModel = ContextModel();

        double answer = expression.evaluate(EvaluationType.REAL, contextModel);

        controller.text = answer.toString();
      } catch (e) {
        controller.text = "Error";
      }
    });
  }

  Widget keypadButton(String value, bool operator) {
    return _Keypadbutton(
      ontap: () {
        addValue(value);
      },
      value: value,
      bgcolor: operator ? Colors.white : Colors.blueAccent,
    );
  }

  Widget actionButton(String value, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(value, style: const TextStyle(fontSize: 24)),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calculator")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: controller,
              readOnly: true,
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 32),
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: GridView.count(
              crossAxisCount: 4,
              padding: const EdgeInsets.all(16),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [
                keypadButton("7", false),
                keypadButton("8", false),
                keypadButton("9", false),
                keypadButton("/", true),

                keypadButton("4", false),
                keypadButton("5", false),
                keypadButton("6", false),
                keypadButton("*", true),

                keypadButton("1", false),
                keypadButton("2", false),
                keypadButton("3", false),
                keypadButton("-", true),

                keypadButton("0", false),
                keypadButton(".", true),
                ElevatedButton(
                  onPressed: deleteLastValue,
                  child: const Icon(Icons.backspace),
                ),
                keypadButton("+", true),

                actionButton("C", clearValue),
                actionButton("=", result),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Keypadbutton extends StatelessWidget {
  final String value;
  final VoidCallback ontap;
  final Color bgcolor;
  const _Keypadbutton({
    Key? key,
    required this.value,
    required this.ontap,
    this.bgcolor = Colors.blueAccent,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Container(
        alignment: .center,
        height: 100,
        width: 150,
        decoration: BoxDecoration(
          color: bgcolor,
          border: Border.all(color: bgcolor, width: 5),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: Colors.grey, offset: Offset(0, 4), blurRadius: 4),
          ],
        ),
        child: Text(value, style: TextStyle(fontSize: 50, fontWeight: .bold)),
      ),
    );
  }
}
