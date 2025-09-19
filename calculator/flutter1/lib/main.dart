import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import 'dart:math' as math;

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatefulWidget {
  const CalculatorApp({super.key});

  @override
  State<CalculatorApp> createState() => _CalculatorAppState();
}

class _CalculatorAppState extends State<CalculatorApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Scientific Calculator',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
        brightness: Brightness.dark,
      ),
      themeMode: _themeMode,
      home: CalculatorScreen(onToggleTheme: _toggleTheme),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  const CalculatorScreen({super.key, required this.onToggleTheme});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _expression = '';
  String _result = '0';
  bool isDeg = true;
  bool isInv = false;
  bool showScientific = false;

  List<String> history = [];

  void _onButtonClick(String value) {
    setState(() {
      if (value == 'AC') {
        _expression = '';
        _result = '0';
      } else if (value == '⌫') {
        if (_expression.isNotEmpty) {
          _expression = _expression.substring(0, _expression.length - 1);
        }
      } else if (value == '=') {
        try {
          String expStr = _expression
              .replaceAll('×', '*')
              .replaceAll('÷', '/')
              .replaceAll('π', math.pi.toString())
              .replaceAll('e', math.e.toString());

            if (!isDeg) {
            expStr = expStr
                .replaceAllMapped(RegExp(r'sin\(([^)]+)\)'), (m) {
                  double val = double.tryParse(m[1]!) ?? 0;
                  return math.sin(val * math.pi / 180).toString();
                })
                .replaceAllMapped(RegExp(r'cos\(([^)]+)\)'), (m) {
                  double val = double.tryParse(m[1]!) ?? 0;
                  return math.cos(val * math.pi / 180).toString();
                })
                .replaceAllMapped(RegExp(r'tan\(([^)]+)\)'), (m) {
                  double val = double.tryParse(m[1]!) ?? 0;
                  return math.tan(val * math.pi / 180).toString();
                });
          } else {
            expStr = expStr
                .replaceAllMapped(RegExp(r'sin\(([^)]+)\)'), (m) {
                  double val = double.tryParse(m[1]!) ?? 0;
                  return math.sin(val).toString();
                })
                .replaceAllMapped(RegExp(r'cos\(([^)]+)\)'), (m) {
                  double val = double.tryParse(m[1]!) ?? 0;
                  return math.cos(val).toString();
                })
                .replaceAllMapped(RegExp(r'tan\(([^)]+)\)'), (m) {
                  double val = double.tryParse(m[1]!) ?? 0;
                  return math.tan(val).toString();
                });
          }
          expStr = expStr.replaceAllMapped(RegExp(r'ln\(([^)]+)\)'), (m) {
            return '(${math.log(double.tryParse(m[1]!) ?? 0)})';
          });

          expStr = expStr.replaceAllMapped(RegExp(r'log\(([^)]+)\)'), (m) {
            double val = double.tryParse(m[1]!) ?? 0;
            return (math.log(val) / math.log(10)).toString();
          });

          expStr = expStr.replaceAllMapped(RegExp(r'(\d+(\.\d+)?)%(\d+(\.\d+)?)'), (m) {
            return '(${m[1]}/100*${m[3]})';
          });

          expStr = expStr.replaceAllMapped(RegExp(r'(\d+(\.\d+)?)%'), (m) {
            return '(${m[1]}/100)';
          });

          Parser p = Parser();
          Expression exp = p.parse(expStr);
          ContextModel cm = ContextModel();
          double eval = exp.evaluate(EvaluationType.REAL, cm);

          if (eval == eval.toInt()) {
            _result = eval.toInt().toString();
          } else {
            _result = eval.toString();
          }

          history.add("$_expression = $_result");
          // _expression = _result;
        } catch (e) {
          _result = 'Error';
        }
      } else if (value == 'Deg') {
        isDeg = false;
      } else if (value == 'Rad') {
        isDeg = true;
      } else if (value == 'Inv') {
        isInv = !isInv;
      } else if (value == 'sin' || value == 'cos' || value == 'tan') {
        _expression += value + '(';
      } else if (value == 'ln' || value == 'log') {
        _expression += value + '(';
      } else if (value == '√') {
        _expression += 'sqrt(';
      } else if (value == '^2') {
        _expression += '^2';
      } else if (value == '^') {
        _expression += '^';
      } else if (value == '!') {
        _expression += '!';
      }else if (value == '()') {
        int openBrackets = '('.allMatches(_expression).length;
        int closeBrackets = ')'.allMatches(_expression).length;

        if (openBrackets > closeBrackets) {
          // there’s an unmatched '(' → insert ')'
          _expression += ')';
        } else {
          // otherwise insert '('
          _expression += '(';
        }
      } else if (value == 'e^x') {
        _expression += 'exp(';
      } else if (value == '10^x') {
        _expression += '10^';
      } else {
        _expression += value;
      }
    });
  }

  Widget _buildButton(String text,
      {Color? color, Color? textColor, double flex = 1}) {
    return Expanded(
      flex: flex.toInt(),
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Theme.of(context).colorScheme.primaryContainer,
            foregroundColor: textColor ?? Theme.of(context).colorScheme.onPrimaryContainer,
            padding: showScientific
                ? const EdgeInsets.symmetric(vertical: 15, horizontal: 20)
                : const EdgeInsets.all(32), // 👈 bigger padding for circular buttons
            shape: showScientific
                ? RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  )
                : const CircleBorder(), // 👈 circular shape when scientific is off
          ),
          onPressed: () => _onButtonClick(text),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color:
                  textColor ?? Theme.of(context).colorScheme.onPrimaryContainer,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.history),
          onPressed: () {
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: const Text("History"),
                content: SizedBox(
                  width: double.maxFinite,
                  height: 200,
                  child: ListView.builder(
                    itemCount: history.length,
                    itemBuilder: (ctx, i) =>
                        Text(history[history.length - 1 - i]),
                  ),
                ),
              ),
            );
          },
        ),
        actions: [
          PopupMenuButton<String>(
            onSelected: (val) {
              if (val == "clear") {
                setState(() => history.clear());
              } else if (val == "theme") {
                widget.onToggleTheme();
              }
            },
            itemBuilder: (ctx) => [
              const PopupMenuItem(value: "clear", child: Text("Clear History")),
              const PopupMenuItem(value: "theme", child: Text("Toggle Theme")),
            ],
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              alignment: Alignment.bottomRight,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                // mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    _expression,
                    style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w400),
                  ),
                  // const SizedBox(height: 10),
                  Text(
                    _result,
                    style: const TextStyle(
                        fontSize: 30, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
          // expand/collapse toggle
          Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
              icon: Icon(
                  showScientific ? Icons.unfold_less : Icons.unfold_more),
              onPressed: () {
                setState(() {
                  showScientific = !showScientific;
                });
              },
            ),
          ),
          Expanded(
            flex: 6,
            child: Column(
              children: [
                if (showScientific) ...[
                  Row(
                    children: [
                      _buildButton(isInv ? '^2' : '√', color: Colors.deepPurple.shade600),
                      _buildButton('π', color: Colors.deepPurple.shade600),
                      _buildButton('^', color: Colors.deepPurple.shade600),
                      _buildButton('!', color: Colors.deepPurple.shade600),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton(isDeg ? 'Deg' : 'Rad',
                          color: Colors.deepPurple.shade600),
                      _buildButton(
                          isInv ? 'sin⁻¹' : 'sin', color: Colors.deepPurple.shade600),
                      _buildButton(
                          isInv ? 'cos⁻¹' : 'cos', color: Colors.deepPurple.shade600),
                      _buildButton(
                          isInv ? 'tan⁻¹' : 'tan', color: Colors.deepPurple.shade600),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton('Inv', color: Colors.deepPurple.shade600),
                      _buildButton(isInv ? 'e^x' : 'e',
                          color: Colors.deepPurple.shade600),
                      _buildButton(isInv ? '10^x' : 'ln',
                          color: Colors.deepPurple.shade600),
                      _buildButton(isInv ? 'log' : 'log',
                          color: Colors.deepPurple.shade600),
                    ],
                  ),
                ],
                Row(
                    children: [
                      _buildButton('AC',
                          color: const Color.fromARGB(255, 36, 6, 173)),
                      _buildButton('()', color: Colors.deepPurple.shade600),
                      _buildButton('%', color: Colors.deepPurple.shade600),
                      _buildButton('÷', color: Colors.deepPurple.shade600),
                    ],
                  ),
                Row(
                  children: [
                    _buildButton('7', color: Colors.deepPurple.shade300),
                    _buildButton('8', color: Colors.deepPurple.shade300),
                    _buildButton('9', color: Colors.deepPurple.shade300),
                    _buildButton('×', color: Colors.deepPurple.shade600),
                  ],
                ),
                Row(
                  children: [
                    _buildButton('4', color: Colors.deepPurple.shade300),
                    _buildButton('5', color: Colors.deepPurple.shade300),
                    _buildButton('6', color: Colors.deepPurple.shade300),
                    _buildButton('-', color: Colors.deepPurple.shade600),
                  ],
                ),
                Row(
                  children: [
                    _buildButton('1', color: Colors.deepPurple.shade300),
                    _buildButton('2', color: Colors.deepPurple.shade300),
                    _buildButton('3', color: Colors.deepPurple.shade300),
                    _buildButton('+', color: Colors.deepPurple.shade600),
                  ],
                ),
                Row(
                  children: [
                    _buildButton('0', color: Colors.grey),
                    _buildButton('.', color: Colors.deepPurple.shade300),
                    _buildButton('⌫', color: Colors.deepPurple.shade300),
                    _buildButton('=', color: Colors.cyan.shade900),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
