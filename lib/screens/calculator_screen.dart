import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final ValueNotifier<String> _outputNotifier = ValueNotifier<String>('0');
  final ValueNotifier<String> _operandNotifier = ValueNotifier<String>('');

  String _currentNumber = "";
  double _num1 = 0;

  @override
  void dispose() {
    _outputNotifier.dispose();
    _operandNotifier.dispose();
    super.dispose();
  }

  void _buttonPressed(String buttonText) {
    if (buttonText == "C") {
      _clear();
    } else if (buttonText == "+/-") {
      _toggleSign();
    } else if (buttonText == "%") {
      _calculatePercentage();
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

  void _toggleSign() {
    if (_currentNumber.isNotEmpty) {
      if (_currentNumber.startsWith('-')) {
        _currentNumber = _currentNumber.substring(1);
      } else {
        _currentNumber = '-$_currentNumber';
      }
      _outputNotifier.value = _currentNumber.replaceAll('.', ',');
    }
  }

  void _calculatePercentage() {
    if (_currentNumber.isEmpty) return;

    double num2 = double.parse(_currentNumber.replaceAll(',', '.'));
    double result = 0;

    if (_operandNotifier.value.isEmpty) {
      result = num2 / 100;
      _currentNumber = result.toString();
      _outputNotifier.value = result
          .toStringAsFixed(result.truncateToDouble() == result ? 0 : 2)
          .replaceAll('.', ',');
      return;
    }

    if (_operandNotifier.value == "+" || _operandNotifier.value == "-") {
      result = _num1 * num2 / 100;
    } else if (_operandNotifier.value == "x" || _operandNotifier.value == "/") {
      result = num2 / 100;
    }

    _currentNumber = result.toString();
    _calculate();
  }

  void _handleNumber(String number) {
    if (number == ".") {
      if (!_currentNumber.contains(".")) {
        _currentNumber = _currentNumber.isEmpty ? "0." : '$_currentNumber.';
      }
    } else {
      if (_currentNumber.length < 9) {
        _currentNumber += number;
      }
    }
    _outputNotifier.value = _currentNumber.replaceAll('.', ',');
  }

  void _handleOperand(String operand) {
    if (_operandNotifier.value.isNotEmpty && _currentNumber.isNotEmpty) {
      _calculate(isFinalCalculation: false);
    }

    if (_currentNumber.isNotEmpty) {
      _num1 = double.parse(_currentNumber.replaceAll(',', '.'));
      _operandNotifier.value = operand;
      _currentNumber = "";
    }
  }

  void _clear() {
    _currentNumber = "";
    _num1 = 0;
    _operandNotifier.value = "";
    _outputNotifier.value = "0";
  }

  void _calculate({bool isFinalCalculation = true}) {
    if (_currentNumber.isEmpty || _operandNotifier.value.isEmpty) return;

    double num2 = double.parse(_currentNumber.replaceAll(',', '.'));
    double result = 0;

    if (_operandNotifier.value == "+") {
      result = _num1 + num2;
    } else if (_operandNotifier.value == "-") {
      result = _num1 - num2;
    } else if (_operandNotifier.value == "x") {
      result = _num1 * num2;
    } else if (_operandNotifier.value == "/") {
      result = _num1 / num2;
    }

    _currentNumber = result.toString();
    _outputNotifier.value = result
        .toStringAsFixed(result.truncateToDouble() == result ? 0 : 2)
        .replaceAll('.', ',');

    if (isFinalCalculation) {
      _operandNotifier.value = "";
      _num1 = 0;
    }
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
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(
                vertical: 24.0,
                horizontal: 12.0,
              ),
              child: ValueListenableBuilder<String>(
                valueListenable: _operandNotifier,
                builder: (context, operand, child) {
                  return ValueListenableBuilder<String>(
                    valueListenable: _outputNotifier,
                    builder: (context, output, child) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: <Widget>[
                          if (operand.isNotEmpty && _currentNumber.isEmpty)
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Text(
                                operand,
                                style: const TextStyle(
                                  fontSize: 32.0,
                                  color: Colors.orange,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          Flexible(
                            child: Text(
                              output,
                              key: const Key('calc_display'),
                              style: const TextStyle(
                                fontSize: 48.0,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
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
                                style: TextStyle(
                                  fontSize: 28.0,
                                  color: Colors.white,
                                ),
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
              ),
            ),
          ],
        ),
      ),
    );
  }
}
