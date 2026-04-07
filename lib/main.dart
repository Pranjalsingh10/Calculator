import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Calculator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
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
  String _output = "0";
  String _input = "";
  double _num1 = 0;
  double _num2 = 0;
  String _operand = "";

  String _formatResult(double value) {
    if (value == value.truncateToDouble()) {
      return value.toInt().toString();
    }
    // Limit decimal places to avoid floating point noise
    return double.parse(value.toStringAsFixed(10))
        .toString()
        .replaceAll(RegExp(r'0+$'), '')
        .replaceAll(RegExp(r'\.$'), '');
  }

  void _buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == "AC") {
        _input = "";
        _num1 = 0;
        _num2 = 0;
        _operand = "";
        _output = "0";
      } else if (buttonText == "+/-") {
        if (_input.isNotEmpty && _input != "0") {
          _input = _input.startsWith("-") ? _input.substring(1) : "-$_input";
          _output = _input;
        }
      } else if (buttonText == "%") {
        if (_input.isNotEmpty) {
          final value = double.tryParse(_input) ?? 0;
          _input = _formatResult(value / 100);
          _output = _input;
        }
      } else if (buttonText == "+" ||
          buttonText == "-" ||
          buttonText == "×" ||
          buttonText == "÷") {
        if (_input.isNotEmpty) {
          _num1 = double.parse(_input);
        }
        _operand = buttonText;
        _input = "";
        _output = _formatResult(_num1);
      } else if (buttonText == ".") {
        if (_input.isEmpty) {
          _input = "0.";
        } else if (!_input.contains(".")) {
          _input += ".";
        }
        _output = _input;
      } else if (buttonText == "=") {
        if (_input.isNotEmpty && _operand.isNotEmpty) {
          _num2 = double.parse(_input);
          double result = 0;
          switch (_operand) {
            case "+":
              result = _num1 + _num2;
              break;
            case "-":
              result = _num1 - _num2;
              break;
            case "×":
              result = _num1 * _num2;
              break;
            case "÷":
              if (_num2 != 0) {
                result = _num1 / _num2;
              } else {
                _output = "Error";
                _input = "";
                _operand = "";
                return;
              }
              break;
          }
          _output = _formatResult(result);
          _num1 = result;
          _input = _output;
          _operand = "";
        }
      } else {
        // Digit pressed
        if (_input == "0") {
          _input = buttonText;
        } else {
          _input = _input + buttonText;
        }
        _output = _input;
      }
    });
  }

  Widget _buildButton(String text, {Color? color, Color? textColor}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Colors.grey[200],
            foregroundColor: textColor ?? Colors.black,
            shape: const CircleBorder(),
            padding: const EdgeInsets.all(24),
          ),
          onPressed: () => _buttonPressed(text),
          child: Text(
            text,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('Calculator')),
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding:
              const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
              child: Text(
                _output,
                style: const TextStyle(
                    fontSize: 72, fontWeight: FontWeight.w300),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          Column(
            children: [
              Row(
                children: [
                  _buildButton('AC', color: Colors.grey[400]),
                  _buildButton('+/-', color: Colors.grey[400]),
                  _buildButton('%', color: Colors.grey[400]),
                  _buildButton('÷',
                      color: Colors.orange, textColor: Colors.white),
                ],
              ),
              Row(
                children: [
                  _buildButton('7'),
                  _buildButton('8'),
                  _buildButton('9'),
                  _buildButton('×',
                      color: Colors.orange, textColor: Colors.white),
                ],
              ),
              Row(
                children: [
                  _buildButton('4'),
                  _buildButton('5'),
                  _buildButton('6'),
                  _buildButton('-',
                      color: Colors.orange, textColor: Colors.white),
                ],
              ),
              Row(
                children: [
                  _buildButton('1'),
                  _buildButton('2'),
                  _buildButton('3'),
                  _buildButton('+',
                      color: Colors.orange, textColor: Colors.white),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[200],
                          foregroundColor: Colors.black,
                          shape: const StadiumBorder(),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 24),
                        ),
                        onPressed: () => _buttonPressed('0'),
                        child: const Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: EdgeInsets.only(left: 16),
                            child: Text(
                              '0',
                              style: TextStyle(
                                  fontSize: 24, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  _buildButton('.'),
                  _buildButton('=',
                      color: Colors.orange, textColor: Colors.white),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ],
      ),
    );
  }
}