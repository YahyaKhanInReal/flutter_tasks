import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String displayNumber = '';
  double firsNumber = 0;
  double secondNumber = 0;
  String operator = '';
  String calculation = '';

  void showResult() {
    setState(() {
      secondNumber = double.parse(displayNumber);

      calculation = "$firsNumber $operator $secondNumber";

      if (operator == '+') {
        displayNumber = (firsNumber + secondNumber).toString();
      } else if (operator == '-') {
        displayNumber = (firsNumber - secondNumber).toString();
      } else if (operator == '*') {
        displayNumber = (firsNumber * secondNumber).toString();
      } else if (operator == '/') {
        displayNumber = (firsNumber / secondNumber).toString();
      } else if (operator == '%') {
        displayNumber = (firsNumber % secondNumber).toString();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculator"),
        centerTitle: true,
        backgroundColor: Colors.blue.shade900,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text(calculation,style: TextStyle(
              fontSize: 30,
              fontWeight: .bold
            ),),
            SizedBox(height: 10),
            Text(displayNumber,style: TextStyle(
              fontSize: 30,
              fontWeight: .bold
            ),),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: .spaceEvenly,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,

                  ),
                  onPressed: () {
                    setState(() {
                      displayNumber = '';
                      calculation = '';
                      firsNumber = 0;
                      secondNumber = 0;
                    });
                  },
                  child: Text("C"),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    setState(() {
                      firsNumber = double.parse(displayNumber);
                      operator = '%';
                      displayNumber = '';
                    });
                  },
                  child: Text("%"),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    setState(() {
                      displayNumber = displayNumber.isNotEmpty
                          ? displayNumber.substring(0, displayNumber.length - 1)
                          : "";
                    });
                  },
                  child: Text("DEL"),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    setState(() {
                      firsNumber = double.parse(displayNumber);
                      operator = '/';
                      displayNumber = '';
                    });
                  },
                  child: Text("/"),
                ),
              ],
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: .spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      displayNumber += '7';
                    });
                  },
                  child: Text("7"),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      displayNumber += '8';
                    });
                  },
                  child: Text("8"),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      displayNumber += '9';
                    });
                  },
                  child: Text("9"),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    setState(() {
                      firsNumber = double.parse(displayNumber);
                      operator = '*';
                      displayNumber = '';
                    });
                  },
                  child: Text("*"),
                ),
              ],
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: .spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      displayNumber += '4';
                    });
                  },
                  child: Text("4"),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      displayNumber += '5';
                    });
                  },
                  child: Text("5"),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      displayNumber += '6';
                    });
                  },
                  child: Text("6"),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    setState(() {
                      firsNumber = double.parse(displayNumber);
                      operator = '-';
                      displayNumber = '';
                    });
                  },
                  child: Text("-"),
                ),
              ],
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: .spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      displayNumber += '1';
                    });
                  },
                  child: Text("1"),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      displayNumber += '2';
                    });
                  },
                  child: Text("2"),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      displayNumber += '3';
                    });
                  },
                  child: Text("3"),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    setState(() {
                      firsNumber = double.parse(displayNumber);
                      operator = '+';
                      displayNumber = '';
                    });
                  },
                  child: Text("+"),
                ),
              ],
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: .spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      displayNumber += '00';
                    });
                  },
                  child: Text("00"),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      displayNumber += '0';
                    });
                  },
                  child: Text("0"),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      displayNumber += '.';
                    });
                  },
                  child: Text("."),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: showResult,
                  child: Text("="),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
