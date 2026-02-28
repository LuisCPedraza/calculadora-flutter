import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _output = "0";
  String _currentNumber = "";
  double _num1 = 0;
  String _operand = "";

  void _buttonPressed(String buttonText) {
    if (buttonText == "C") {
      _clear();
    } else if (buttonText == "+" ||
        buttonText == "-" ||
        buttonText == "/" ||
        buttonText == "x") {
      _handleOperand(buttonText);
    } else if (buttonText == "=") {
      _calculate();
    } else {
      _handleNumber(buttonText);
    }
  }

  void _handleNumber(String number) {
    setState(() {
      if (_currentNumber.length < 9) {
        _currentNumber += number;
        _output = _currentNumber;
      }
    });
  }

  void _handleOperand(String operand) {
    setState(() {
      _num1 = double.parse(_currentNumber);
      _operand = operand;
      _currentNumber = "";
    });
  }

  void _clear() {
    setState(() {
      _output = "0";
      _currentNumber = "";
      _num1 = 0;
      _operand = "";
    });
  }

  void _calculate() {
    setState(() {
      double num2 = double.parse(_currentNumber);
      double result = 0;
      if (_operand == "+") {
        result = _num1 + num2;
      }
      if (_operand == "-") {
        result = _num1 - num2;
      }
      if (_operand == "x") {
        result = _num1 * num2;
      }
      if (_operand == "/") {
        result = _num1 / num2;
      }
      _output = result.toStringAsFixed(
        result.truncateToDouble() == result ? 0 : 2,
      );
      _currentNumber = _output;
      _num1 = 0;
      _operand = "";
    });
  }

  Widget _buildButton(
    String buttonText, {
    Color textColor = Colors.white,
    Color backgroundColor = const Color(0xFF333333),
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          onPressed: () => _buttonPressed(buttonText),
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor,
            padding: const EdgeInsets.all(20.0),
            shape: const CircleBorder(),
          ),
          child: Text(
            buttonText,
            style: TextStyle(fontSize: 28.0, color: textColor),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Calculadora"),
        backgroundColor: Colors.black,
      ),
      body: Column(
        children: <Widget>[
          Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(
              vertical: 24.0,
              horizontal: 12.0,
            ),
            child: Text(
              _output,
              style: const TextStyle(
                fontSize: 48.0,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const Expanded(child: Divider()),
          Column(
            children: [
              Row(
                children: <Widget>[
                  _buildButton("C", backgroundColor: Colors.grey),
                  _buildButton("+/-", backgroundColor: Colors.grey),
                  _buildButton("%", backgroundColor: Colors.grey),
                  _buildButton("/", backgroundColor: Colors.orange),
                ],
              ),
              Row(
                children: <Widget>[
                  _buildButton("7"),
                  _buildButton("8"),
                  _buildButton("9"),
                  _buildButton("x", backgroundColor: Colors.orange),
                ],
              ),
              Row(
                children: <Widget>[
                  _buildButton("4"),
                  _buildButton("5"),
                  _buildButton("6"),
                  _buildButton("-", backgroundColor: Colors.orange),
                ],
              ),
              Row(
                children: <Widget>[
                  _buildButton("1"),
                  _buildButton("2"),
                  _buildButton("3"),
                  _buildButton("+", backgroundColor: Colors.orange),
                ],
              ),
              Row(
                children: <Widget>[
                  Expanded(
                    flex: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: ElevatedButton(
                        onPressed: () => _buttonPressed("0"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF333333),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 86,
                            vertical: 20,
                          ),
                          shape: const StadiumBorder(),
                        ),
                        child: const Text(
                          "0",
                          style: TextStyle(fontSize: 28.0, color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                  _buildButton("."),
                  _buildButton("=", backgroundColor: Colors.orange),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
