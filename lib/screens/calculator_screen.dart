import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  double first = 0;
  double second = 0;
  String operator = "";
  String input = "";

  final List<String> characters = [
    "C",
    "",
    "/",
    "DEL",
    "1",
    "2",
    "3",
    "+",
    "4",
    "5",
    "6",
    "-",
    "7",
    "8",
    "9",
    "X",
    "%",
    "0",
    ".",
    "=",
  ];

  bool isOperator(String value) {
    if (value == "+" ||
        value == "-" ||
        value == "%" ||
        value == "/" ||
        value == "X") {
      return true;
    }

    return false;
  }

  String calculate() {
    double? result;
    if (operator == "+") {
      result = first + second;
    } else if (operator == "-") {
      result = first - second;
    } else if (operator == "%") {
      result = first % second;
    } else if (operator == "/") {
      result = first / second;
    } else if (operator == "X") {
      result = first * second;
    }

    return "$result";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 50, horizontal: 10),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 150,
                alignment: Alignment.bottomRight,
                color: Colors.grey.shade200,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      operator,
                      textDirection: TextDirection.rtl,
                      style: TextStyle(fontSize: 35),
                    ),
                    Spacer(),
                    Text(
                      input,
                      textDirection: TextDirection.rtl,
                      style: TextStyle(fontSize: 50),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 30),

              Expanded(
                child: GridView.count(
                  crossAxisCount: 4,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 20,
                  children: characters.map((ele) {
                    return ElevatedButton(
                      onPressed: () {
                        if (ele == "C") {
                          setState(() {
                            input = "";
                            operator = '';
                            first = 0;
                            second = 0;
                            operator = "";
                          });
                        } else if (ele == "<-") {
                          setState(() {
                            input = input.substring(0, input.length - 1);
                          });
                        } else if (isOperator(ele)) {
                          setState(() {
                            first = double.parse(input);
                            operator = ele;
                            input = "";
                          });
                        } else if (ele == "=") {
                          second = double.parse(input);
                          setState(() {
                            input = calculate();
                            first = 0;
                            second = 0;
                            operator = "";
                          });
                        } else {
                          setState(() {
                            input = input + ele;
                          });
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            (isOperator(ele) ||
                                ele == "C" ||
                                ele == "<-" ||
                                ele == "" ||
                                ele == "=")
                            ? Colors.blue[300]
                            : Colors.red[400],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(40),
                        ),
                        elevation: 2,
                      ),
                      child: Text(
                        ele,
                        style: TextStyle(fontSize: 20, color: Colors.black),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
