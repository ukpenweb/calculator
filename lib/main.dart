import 'package:flutter/material.dart';

void main() => runApp(const CalculatorApp());

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Web Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: const Color(0xFFF5EFFF)),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String display = "0";
  String operand = "";
  double? firstNum;
  bool shouldClear = false;

  void input(String val) {
    setState(() {
      if (val == "C") {
        display = "0";
        firstNum = null;
        operand = "";
      } else if (["+", "-", "×", "÷"].contains(val)) {
        operand = val;
        firstNum = double.tryParse(display);
        shouldClear = true;
      } else if (val == "=") {
        double? secondNum = double.tryParse(display);
        if (firstNum != null && secondNum != null && operand.isNotEmpty) {
          double? result;
          switch (operand) {
            case "+":
              result = firstNum! + secondNum;
              break;
            case "-":
              result = firstNum! - secondNum;
              break;
            case "×":
              result = firstNum! * secondNum;
              break;
            case "÷":
              result = secondNum == 0 ? null : firstNum! / secondNum;
              break;
          }
          display = result?.toString() ?? "Error";
          operand = "";
          firstNum = null;
          shouldClear = true;
        }
      } else {
        if (shouldClear || display == "0") {
          display = val;
          shouldClear = false;
        } else {
          display += val;
        }
      }
    });
  }

  Widget buildButton(String text, {Color? color, double fontSize = 24}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          onPressed: () => input(text),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 20),
            backgroundColor: color ?? Colors.indigo,
            shape: const StadiumBorder(),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double screenWidth = constraints.maxWidth;
        double fontSize = screenWidth < 500 ? 18 : 24;

        return Scaffold(
          appBar: AppBar(
            title: const Text("Flutter Web Calculator"),
            backgroundColor: Colors.indigo,
          ),
          body: Column(
            children: [
              Expanded(
                child: Container(
                  alignment: Alignment.bottomRight,
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    display,
                    style: TextStyle(
                      fontSize: screenWidth < 500 ? 36 : 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Column(
                children: [
                  Row(
                    children: [
                      buildButton("7", fontSize: fontSize),
                      buildButton("8", fontSize: fontSize),
                      buildButton("9", fontSize: fontSize),
                      buildButton(
                        "÷",
                        color: Colors.orange,
                        fontSize: fontSize,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      buildButton("4", fontSize: fontSize),
                      buildButton("5", fontSize: fontSize),
                      buildButton("6", fontSize: fontSize),
                      buildButton(
                        "×",
                        color: Colors.orange,
                        fontSize: fontSize,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      buildButton("1", fontSize: fontSize),
                      buildButton("2", fontSize: fontSize),
                      buildButton("3", fontSize: fontSize),
                      buildButton(
                        "-",
                        color: Colors.orange,
                        fontSize: fontSize,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      buildButton("0", fontSize: fontSize),
                      buildButton(".", fontSize: fontSize),
                      buildButton("C", color: Colors.red, fontSize: fontSize),
                      buildButton(
                        "+",
                        color: Colors.orange,
                        fontSize: fontSize,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      buildButton("=", color: Colors.green, fontSize: fontSize),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
