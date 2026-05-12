import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator App',
      debugShowCheckedModeBanner: false,
      home: CalculatorApp()
    );
  }
}

class CalculatorApp extends StatefulWidget {
  @override
  State<CalculatorApp> createState() => _CalculatorAppState();
}

class _CalculatorAppState extends State<CalculatorApp> {
  String total = "";
  String firstNumber = "";
  String operators = "";

  @override
  Widget build(BuildContext context) {
    double size = MediaQuery.of(context).size.width / 4.5;
    double height = MediaQuery.of(context).size.height / 6;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [

            /// DISPLAY
            Container(
              alignment: Alignment.bottomRight,
              padding: EdgeInsets.all(20),
              child: Text(
                total.isEmpty ? "0" : total,
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            /// ROW 1
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                calculatorCode("7", Colors.black, Colors.white, size, height),
                calculatorCode("8", Colors.black, Colors.white, size, height),
                calculatorCode("9", Colors.black, Colors.white, size, height),
                calculatorCode("/", Colors.orange, Colors.white, size, height),
              ],
            ),

            /// ROW 2
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                calculatorCode("4", Colors.black, Colors.white, size, height),
                calculatorCode("5", Colors.black, Colors.white, size, height),
                calculatorCode("6", Colors.black, Colors.white, size, height),
                calculatorCode("*", Colors.orange, Colors.white, size, height),
              ],
            ),

            /// ROW 3
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                calculatorCode("1", Colors.black, Colors.white, size, height),
                calculatorCode("2", Colors.black, Colors.white, size, height),
                calculatorCode("3", Colors.black, Colors.white, size, height),
                calculatorCode("-", Colors.orange, Colors.white, size, height),
              ],
            ),

            /// ROW 4
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                calculatorCode("C", Colors.red, Colors.white, size, height),
                calculatorCode("0", Colors.black, Colors.white, size, height),
                calculatorCode("=", Colors.green, Colors.white, size, height),
                calculatorCode("+", Colors.orange, Colors.white, size, height),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget calculatorCode(
    String number,
    Color bgColor,
    Color fontColor,
    double size,
    double height,
  ) {
    return GestureDetector(
      onTap: () {

        /// CLEAR
        if (number == "C") {
          setState(() {
            total = "";
            firstNumber = "";
            operators = "";
          });
        }

        /// OPERATOR
        else if (
        number == "+" ||
            number == "-" ||
            number == "*" ||
            number == "/"
        ) {
          setState(() {
            firstNumber = total;
            operators = number;
            total = "";
          });
        }

        /// EQUAL
        else if (number == "=") {

          double num1 = double.parse(firstNumber);
          double num2 = double.parse(total);

          setState(() {

            if (operators == "+") {
              total = (num1 + num2).toString();
            }

            else if (operators == "-") {
              total = (num1 - num2).toString();
            }

            else if (operators == "*") {
              total = (num1 * num2).toString();
            }

            else if (operators == "/") {
              total = (num1 / num2).toString();
            }

          });
        }

        /// NUMBER
        else {
          setState(() {
            total = total + number;
          });
        }
      },

      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Container(
          alignment: Alignment.center,
          width: size,
          height: height,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Text(
            number,
            style: TextStyle(
              fontSize: 28,
              color: fontColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}