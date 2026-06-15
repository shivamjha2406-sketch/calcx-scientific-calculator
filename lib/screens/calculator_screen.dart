import 'package:flutter/material.dart';
import '../widgets/mode_dialog.dart';
import '../models/calc_mode.dart';
import '../logic/calculator_logic.dart';
import '../widgets/calc_button.dart';
import '../widgets/display_panel.dart';
import 'dart:math';
import '../widgets/equation_dialog.dart';
import 'equation_screen.dart';
import 'matrix_screen.dart';
import 'table_screen.dart';
import 'vector_screen.dart';
import 'stat_screen.dart';
import 'complex_screen.dart';
class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() =>
      _CalculatorScreenState();
}

class _CalculatorScreenState
    extends State<CalculatorScreen> {

  final CalculatorLogic logic = CalculatorLogic();

  bool shiftOn = false;
  bool alphaOn = false;

  void tap(String value) {
    setState(() {
      logic.input(value);
    });
  }

  double parseInput(String text) {

    text = text.trim().replaceAll(' ', '');

    if (!text.contains('π')) {
      return double.parse(text);
    }

    // π
    if (text == 'π') {
      return pi;
    }

    // -π
    if (text == '-π') {
      return -pi;
    }

    // 3π
    if (RegExp(r'^-?\d+(\.\d+)?π$').hasMatch(text)) {

      String coeff =
      text.replaceAll('π', '');

      return double.parse(coeff) * pi;
    }

    // π/2
    if (text.startsWith('π/')) {

      double divisor =
      double.parse(
        text.substring(2),
      );

      return pi / divisor;
    }

    // 3π/2
    if (text.contains('π/')) {

      List<String> parts =
      text.split('π/');

      double coeff =
      double.parse(parts[0]);

      double divisor =
      double.parse(parts[1]);

      return coeff * pi / divisor;
    }

    return double.parse(text);
  }

  void calculate() {

    setState(() {

      if (logic.expression
          .contains('&')) {

        performBitwise('&');

      } else if (logic.expression
          .contains('|')) {

        performBitwise('|');

      } else if (logic.expression
          .contains('⊕')) {

        performBitwise('⊕');

      } else {

        logic.calculate();
      }
    });
  }

  void applyFunction(String fn) {
    setState(() {
      logic.applyFunction(fn);
    });
  }

  void openModeDialog() async {

    final CalcMode? mode =
    await showDialog<CalcMode>(

      context: context,

      builder: (context) {

        return ModeDialog(

          onModeSelected: (selectedMode) {

            Navigator.pop(
              context,
              selectedMode,
            );
          },
        );
      },
    );

    if (!mounted) return;

    if (mode != null) {

      setState(() {

        logic.setMode(mode);
      });

      if (mode ==
          CalcMode.baseN) {

        openBaseNDialog();
      }

      else if (mode ==
          CalcMode.equation) {

        openEquationDialog();
      }

      else if (mode ==
          CalcMode.matrix) {

        Navigator.push(

          context,

          MaterialPageRoute(

            builder: (_) =>
            const MatrixScreen(),
          ),
        );
      }

      else if (mode ==
          CalcMode.table) {

        Navigator.push(

          context,

          MaterialPageRoute(

            builder: (_) =>
            const TableScreen(),
          ),
        );
      }

      else if (mode == CalcMode.vector) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const VectorScreen(),
          ),
        );
      }
      else if (mode == CalcMode.stat) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const StatScreen(),
          ),
        );
      }
      else if (mode == CalcMode.cmplx) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const ComplexScreen(),
          ),
        );
      }
    }
  }

  void openBaseNDialog() async {
    final selectedBase = await showDialog<String>(
      context: context,
      builder: (context) {
        return SimpleDialog(
          backgroundColor: const Color(0xFF1F1F1F),
          title: const Text(
            'BASE-N',
            style: TextStyle(
              color: Colors.orange,
              fontWeight: FontWeight.bold,
            ),
          ),
          children: [
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, 'BIN'),
              child: const Text('BIN',
                  style: TextStyle(color: Colors.white, fontSize: 20)),
            ),
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, 'OCT'),
              child: const Text('OCT',
                  style: TextStyle(color: Colors.white, fontSize: 20)),
            ),
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, 'DEC'),
              child: const Text('DEC',
                  style: TextStyle(color: Colors.white, fontSize: 20)),
            ),
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, 'HEX'),
              child: const Text('HEX',
                  style: TextStyle(color: Colors.white, fontSize: 20)),
            ),
          ],
        );
      },
    );

    if (!mounted) return;

    if (selectedBase != null) {
      setState(() {
        logic.baseN.setBase(selectedBase);
        logic.clearAll();
        // Show base name in result so screen isn't blank
        logic.result = '0';
      });
    }
  }

  void openEquationDialog() {

    showDialog(

      context: context,

      builder: (_) {

        return EquationDialog(

          onEquationSelected: (type) {

            Future.delayed(
              const Duration(milliseconds: 100),
                  () {

                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder: (_) => EquationScreen(
                      equationType: type,
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  void showDerivativeDialog() {

    TextEditingController
    exprController =
    TextEditingController();

    TextEditingController
    xController =
    TextEditingController();

    showDialog(
      context: context,
      builder: (_) {

        return AlertDialog(

          title:
          const Text(
            'Derivative',
          ),

          content: Column(
            mainAxisSize:
            MainAxisSize.min,

            children: [

              TextField(
                controller:
                exprController,
                decoration:
                const InputDecoration(
                  labelText:
                  'f(x)',
                ),
              ),

              TextField(
                controller:
                xController,
                decoration:
                const InputDecoration(
                  labelText:
                  'x',
                ),
              ),
            ],
          ),

          actions: [

            TextButton(
              onPressed: () {

                double x =
                parseInput(
                  xController.text,
                );

                double ans =
                logic
                    .numericalDerivative(
                  exprController
                      .text,
                  x,
                );

                setState(() {

                  logic.result =
                      ans
                          .toStringAsFixed(
                          10);
                });

                Navigator.pop(
                    context);
              },

              child:
              const Text(
                'OK',
              ),
            ),
          ],
        );
      },
    );
  }

  void showIntegralDialog() {

    TextEditingController
    exprController =
    TextEditingController();

    TextEditingController
    aController =
    TextEditingController();

    TextEditingController
    bController =
    TextEditingController();

    showDialog(
      context: context,
      builder: (_) {

        return AlertDialog(

          title:
          const Text(
            'Integral',
          ),

          content: Column(
            mainAxisSize:
            MainAxisSize.min,

            children: [

              TextField(
                controller:
                exprController,
                decoration:
                const InputDecoration(
                  labelText:
                  'f(x)',
                ),
              ),

              TextField(
                controller:
                aController,
                decoration:
                const InputDecoration(
                  labelText:
                  'Lower',
                ),
              ),

              TextField(
                controller:
                bController,
                decoration:
                const InputDecoration(
                  labelText:
                  'Upper',
                ),
              ),
            ],
          ),

          actions: [

            TextButton(

              onPressed: () {

                try {

                  double a =
                  parseInput(
                    aController.text,
                  );

                  double b =
                  parseInput(
                    bController.text,
                  );

                  double ans =
                  logic.numericalIntegral(
                    exprController.text,
                    a,
                    b,
                  );

                  print(ans);

                  setState(() {

                    logic.result =
                        ans.toStringAsFixed(10);
                  });

                  Navigator.pop(context);

                } catch (e) {

                  print(e);
                }
              },

              child: const Text(
                'OK',
              ),
            ),
          ],
        );
      },
    );
  }

  // ── Helper: is a digit valid for current BASE-N mode? ──────────
  bool _digitAllowed(String digit) {
    if (logic.currentMode != CalcMode.baseN) return true;
    return logic.baseN.isValidDigit(digit.toUpperCase());
  }

  // ── BASE-N number pad (replaces standard 0-9 rows) ─────────────
  Widget _buildBaseNPad() {
    final String base = logic.baseN.currentBase;

    return Column(
      children: [
        // HEX letters row (A-F) — only in HEX
        if (base == 'HEX')
          Row(
            children: ['A', 'B', 'C', 'D', 'E', 'F'].map((h) =>
                CalcButton(
                  text: h,
                  onPressed: () => tap(h),
                ),
            ).toList(),
          ),

        // Bitwise ops row
        Row(
          children: [
            CalcButton(
              text: 'AND',
              backgroundColor: const Color(0xFF3A3A6A),
              onPressed: () => tap('&'),
            ),
            CalcButton(
              text: 'OR',
              backgroundColor: const Color(0xFF3A3A6A),
              onPressed: () => tap('|'),
            ),
            CalcButton(
              text: 'XOR',
              backgroundColor: const Color(0xFF3A3A6A),
              onPressed: () => tap('⊕'),
            ),

            CalcButton(
              text: 'NOT',
              backgroundColor: const Color(0xFF3A3A6A),

              onPressed: () {

                setState(() {

                  try {

                    int value = int.parse(

                      logic.expression.isEmpty
                          ? '0'
                          : logic.expression,

                      radix:
                      logic.baseN.currentBase == 'BIN'
                          ? 2
                          : logic.baseN.currentBase == 'OCT'
                          ? 8
                          : logic.baseN.currentBase == 'HEX'
                          ? 16
                          : 10,
                    );

                    int result = ~value;

                    logic.result =
                        result.toRadixString(

                          logic.baseN.currentBase == 'BIN'
                              ? 2
                              : logic.baseN.currentBase == 'OCT'
                              ? 8
                              : logic.baseN.currentBase == 'HEX'
                              ? 16
                              : 10,
                        ).toUpperCase();

                    logic.expression =
                        logic.result;

                  } catch (e) {

                    logic.result = 'Error';
                  }
                });
              },
            ),


          ],
        ),

        // Base conversion row
        Row(
          children: ['BIN', 'OCT', 'DEC', 'HEX'].map((b) =>
              CalcButton(
                text: b,
                backgroundColor: logic.baseN.currentBase == b
                    ? Colors.orange
                    : const Color(0xFF3A3A3A),
                onPressed: () {
                  setState(() {
                    final converted = logic.baseN.convert(
                      logic.expression.isEmpty ? '0' : logic.expression,
                      logic.baseN.currentBase,
                      b,
                    );
                    logic.baseN.setBase(b);
                    logic.expression = converted;
                    logic.result = converted;
                  });
                },
              ),
          ).toList(),
        ),

        // Number rows — digits disabled based on base
        Row(
          children: ['7', '8', '9'].map((d) =>
              CalcButton(
                text: d,
                backgroundColor: _digitAllowed(d)
                    ? const Color(0xFF2B2B2B)
                    : const Color(0xFF1A1A1A),
                onPressed: _digitAllowed(d) ? () => tap(d) : () {},
              ),
          ).toList()
            ..add(CalcButton(
              text: 'DEL',
              backgroundColor: Colors.grey,
              onPressed: () => setState(() => logic.deleteLast()),
            ))
            ..add(CalcButton(
              text: 'AC',
              backgroundColor: Colors.deepOrange,
              onPressed: () => setState(() => logic.clearAll()),
            )),
        ),

        Row(
          children: ['4', '5', '6'].map((d) =>
              CalcButton(
                text: d,
                backgroundColor: _digitAllowed(d)
                    ? const Color(0xFF2B2B2B)
                    : const Color(0xFF1A1A1A),
                onPressed: _digitAllowed(d) ? () => tap(d) : () {},
              ),
          ).toList()
            ..add(CalcButton(
              text: '+',
              backgroundColor: Colors.deepOrange,
              onPressed: () => tap('+'),
            ))
            ..add(CalcButton(
              text: '-',
              backgroundColor: Colors.deepOrange,
              onPressed: () => tap('-'),
            )),
        ),

        Row(
          children: ['1', '2', '3'].map((d) =>
              CalcButton(
                text: d,
                backgroundColor: _digitAllowed(d)
                    ? const Color(0xFF2B2B2B)
                    : const Color(0xFF1A1A1A),
                onPressed: _digitAllowed(d) ? () => tap(d) : () {},
              ),
          ).toList()
            ..add(CalcButton(
              text: '×',
              backgroundColor: Colors.deepOrange,
              onPressed: () => tap('×'),
            ))
            ..add(CalcButton(
              text: '÷',
              backgroundColor: Colors.deepOrange,
              onPressed: () => tap('÷'),
            )),
        ),

        Row(
          children: [
            CalcButton(
              text: '0',
              onPressed: () => tap('0'),
            ),
            CalcButton(
              text: '=',
              backgroundColor: Colors.green,
              onPressed: calculate,
            ),
            // Spacers to fill row
            CalcButton(text: '', onPressed: () {}),
            CalcButton(text: '', onPressed: () {}),
            CalcButton(text: '', onPressed: () {}),
          ],
        ),

        // Multi-base result display
        _buildBaseNDisplay(),
      ],
    );
  }

  // Shows value in all 4 bases simultaneously (like real fx-991)
  Widget _buildBaseNDisplay() {
    String raw =
    logic.expression.isEmpty
        ? '0'
        : logic.expression;

    // Strip any operator from expression for conversion display
    String numPart = raw.split(RegExp(r'AND|OR|XOR|NOT')).last.trim();
    if (numPart.isEmpty) numPart = '0';

    Map<String, String> bases = {};

    try {

      for (var b in ['BIN', 'OCT', 'DEC', 'HEX']) {

        bases[b] = logic.baseN.convert(
          numPart,
          logic.baseN.currentBase,
          b,
        );
      }

    } catch (_) {

      for (var b in ['BIN', 'OCT', 'DEC', 'HEX']) {

        bases[b] = '---';
      }
    }
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 3),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFB7D7A8),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: bases.entries.map((e) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: logic.baseN.currentBase == e.key
                      ? Colors.orange
                      : const Color(0xFF3A5A3A),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  e.key,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: logic.baseN.currentBase == e.key
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ),
              Text(
                e.value,
                style: TextStyle(
                  color: const Color(0xFF0D1B5E),
                  fontSize: 15,
                  fontWeight: logic.baseN.currentBase == e.key
                      ? FontWeight.bold
                      : FontWeight.normal,
                  fontFamily: 'monospace',
                ),
              ),
            ],
          ),
        )).toList(),
      ),
    );
  }

  void performBitwise(
      String op,
      ) {

    try {

      List<String> parts =
      logic.expression
          .split(op);


      if (parts.length != 2) {
        logic.result = 'Error';
        return;
      }

      int a = int.parse(

        parts[0]
            .trim()
            .toUpperCase(),

        radix:
        logic.baseN.currentBase == 'BIN'
            ? 2
            : logic.baseN.currentBase == 'OCT'
            ? 8
            : logic.baseN.currentBase == 'HEX'
            ? 16
            : 10,
      );

      int b = int.parse(

        parts[1]
            .trim()
            .toUpperCase(),

        radix:
        logic.baseN.currentBase == 'BIN'
            ? 2
            : logic.baseN.currentBase == 'OCT'
            ? 8
            : logic.baseN.currentBase == 'HEX'
            ? 16
            : 10,
      );

      int result;

      switch (op) {

        case '&':
          result = a & b;
          break;

        case '|':
          result = a | b;
          break;

        case '⊕':
          result = a ^ b;
          break;

        default:
          result = 0;
      }

      logic.result =
          result.toRadixString(

            logic.baseN.currentBase == 'BIN'
                ? 2
                : logic.baseN.currentBase == 'OCT'
                ? 8
                : logic.baseN.currentBase == 'HEX'
                ? 16
                : 10,
          ).toUpperCase();


    } catch (e) {

      logic.result = 'Error';
    }
  }

  void showHistory() {

    showDialog(

      context: context,

      builder: (_) {

        return AlertDialog(

          title: const Text(
            'History',
          ),

          content: SizedBox(

            width: double.maxFinite,

            child: ListView.builder(

              shrinkWrap: true,

              itemCount:
              logic.history.length,

              itemBuilder: (
                  context,
                  index,
                  ) {

                return ListTile(

                  title: Text(
                    logic.history[index],
                  ),
                );
              },
            ),
          ),

          actions: [

            TextButton(

              onPressed: () {

                Navigator.pop(
                  context,
                );
              },

              child: const Text(
                'Close',
              ),
            ),
          ],
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      body: SafeArea(
        child: Column(
          children: [

            // DISPLAY
            DisplayPanel(
              expression: logic.expression,
              result: logic.result,
              angleMode: logic.angleMode,
              currentMode: logic.currentMode.name.toUpperCase(),
              shiftOn: shiftOn,
              alphaOn: alphaOn,
              baseMode: logic.currentMode == CalcMode.baseN
                  ? logic.baseN.currentBase
                  : null,
            ),

            // SCROLLABLE KEYPAD AREA
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: Column(
                    children: [
                      const SizedBox(height: 6),

                      // ── BASE-N MODE ─────────────────────────────

                      if (logic.currentMode ==
                          CalcMode.baseN) ...[

                        _buildBaseNPad(),

                      ] else ...[



                        // ROW 1 — CONTROL
                        Row(
                          children: [

                            CalcButton(
                              text: 'MODE',
                              fontSize: 14,
                              backgroundColor: Colors.blueGrey,
                              onPressed: openModeDialog,
                            ),

                            CalcButton(
                              text: 'SHIFT',
                              fontSize: 14,
                              backgroundColor: Colors.orange,
                              onPressed: () {
                                setState(() {
                                  shiftOn = !shiftOn;
                                  if (shiftOn) alphaOn = false;
                                });
                              },
                            ),

                            CalcButton(
                              text: 'ALP',
                              fontSize: 14,
                              backgroundColor: Colors.red,
                              onPressed: () {
                                setState(() {
                                  alphaOn = !alphaOn;
                                  if (alphaOn) shiftOn = false;
                                });
                              },
                            ),

                            CalcButton(
                              text: logic.angleMode,
                              fontSize: 14,
                              backgroundColor: Colors.teal,
                              onPressed: () =>
                                  setState(() => logic.toggleAngleMode()),
                            ),

                            CalcButton(
                              text: 'DEL',
                              fontSize: 14,
                              backgroundColor: Colors.grey,
                              onPressed: () =>
                                  setState(() => logic.deleteLast()),
                            ),

                            CalcButton(
                              text: 'AC',
                              fontSize: 14,
                              backgroundColor: Colors.deepOrange,
                              onPressed: () =>
                                  setState(() => logic.clearAll()),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),


                        Row(
                          children: [

                            CalcButton(
                              text: shiftOn
                                  ? 'sin⁻¹'
                                  : alphaOn
                                  ? 'sinh'
                                  : 'sin',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: () {

                                if (shiftOn) {
                                  applyFunction('sin⁻¹');
                                }
                                else if (alphaOn) {
                                  applyFunction('sinh');
                                }
                                else {
                                  applyFunction('sin');
                                }
                              },
                            ),

                            CalcButton(
                              text: shiftOn
                                  ? 'cos⁻¹'
                                  : alphaOn
                                  ? 'cosh'
                                  : 'cos',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: () {
                                if (shiftOn) {
                                applyFunction('cos⁻¹');
                              }
                              else if (alphaOn) {
                                applyFunction('cosh');
                              }
                              else {
                                applyFunction('cos');
                              }},
                            ),

                            CalcButton(
                              text: shiftOn
                                  ? 'tan⁻¹'
                                  : alphaOn
                                  ? 'tanh'
                                  : 'tan',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: () {
                                if (shiftOn) {
                                  applyFunction('tan⁻¹');
                                }
                                else if (alphaOn) {
                                  applyFunction('tanh');
                                }
                                else {
                                  applyFunction('tan');
                                }
                              },
                            ),

                            CalcButton(
                              text: shiftOn
                                  ? '10ˣ'
                                  : 'log',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: () {
                                if (shiftOn) {
                                  applyFunction('10ˣ');
                                }
                                else if (alphaOn) {
                                  applyFunction('log');
                                }
                                else {
                                  applyFunction('log');
                                }
                              },
                            ),
                          ],
                        ),


                        Row(
                          children: [

                            CalcButton(
                              text: shiftOn
                                  ? 'cosec⁻¹'
                                  : alphaOn
                                  ? 'cosech'
                                  : 'cosec',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: () {
                                if (shiftOn) {
                                  applyFunction('cosec⁻¹');
                                }
                                else if (alphaOn) {
                                  applyFunction('cosech');
                                }
                                else {
                                  applyFunction('cosec');
                                }
                              },
                            ),

                            CalcButton(
                              text: shiftOn
                                  ? 'sec⁻¹'
                                  : alphaOn
                                  ? 'sech'
                                  : 'sec',
                              fontSize: 16,
                              backgroundColor: Colors.black87,

                              onPressed: () {
                                if (shiftOn) {
                                  applyFunction('sec⁻¹');
                                }
                                else if (alphaOn) {
                                  applyFunction('sech');
                                }
                                else {
                                  applyFunction('sec');
                                }
                              },
                            ),

                            CalcButton(
                              text: shiftOn
                                  ? 'cot⁻¹'
                                  : alphaOn
                                  ? 'coth'
                                  : 'cot',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: () {
                                if (shiftOn) {
                                  applyFunction('cot⁻¹');
                                }
                                else if (alphaOn) {
                                  applyFunction('coth');
                                }
                                else {
                                  applyFunction('cot');
                                }
                              },
                            ),

                            CalcButton(
                              text: shiftOn
                                  ? 'eˣ'
                                  : 'ln',

                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: () {
                                if (shiftOn) {
                                applyFunction('eˣ');
                              }
                              else if (alphaOn) {
                                applyFunction('ln');
                              }
                              else {
                                applyFunction('ln');
                              }},
                            ),
                          ],
                        ),

                        Row(
                          children: [

                            CalcButton(
                              text: 'MC',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: () {
                                logic.memoryClear();
                                setState(() {});
                              },
                            ),

                            CalcButton(
                              text: 'MR',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: () {
                                logic.memoryRecall();
                                setState(() {});
                              },
                            ),

                            CalcButton(
                              text: 'M+',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: () {
                                logic.memoryAdd();
                                setState(() {});
                              },
                            ),

                            CalcButton(
                              text: 'M-',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: () {
                                logic.memorySubtract();
                                setState(() {});
                              },
                            ),
                          ],
                        ),

                        Row(
                          children: [

                            CalcButton(
                                text: 'nCr',
                                fontSize: 16,
                                backgroundColor: Colors.black87,
                                onPressed: () {
                                  setState(() {
                                    logic.input(' nCr ');
                                  });
                                }
                            ),

                            CalcButton(
                                text: 'nPr',
                                fontSize: 16,
                                backgroundColor: Colors.black87,
                                onPressed: () {
                                  setState(() {
                                    logic.input(' nPr ');
                                  });
                                }
                            ),

                            CalcButton(
                              text: 'x²',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: () => applyFunction('x²'),
                            ),

                            CalcButton(
                              text: 'xⁿ',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: () => tap('^'),
                            ),

                            CalcButton(
                              text: 'n!',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: () => applyFunction('n!'),
                            ),
                          ],
                        ),

                        Row(
                          children: [

                            CalcButton(
                              text: '√',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: () => applyFunction('√'),
                            ),

                            CalcButton(
                              text: '1/x',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: () => applyFunction('1/x'),
                            ),

                            CalcButton(
                              text: '∫',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed:
                              showIntegralDialog,
                            ),

                            CalcButton(
                              text: 'd/dx',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed:
                              showDerivativeDialog,
                            ),

                            CalcButton(
                              text: 'Ans',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: () => tap('Ans'),
                            ),
                          ],
                        ),

                        Row(
                          children: [

                            CalcButton(
                              text: 'Σ',
                                fontSize: 16,
                                backgroundColor: Colors.black87,
                                onPressed: () {
                                  setState(() {
                                    logic.input(' Σ ');
                                  });
                                }
                            ),

                            CalcButton(
                              text: 'Π',
                                fontSize: 16,
                                backgroundColor: Colors.black87,
                                onPressed: () {
                                  setState(() {
                                    logic.input(' Π ');
                                  });
                                }
                            ),

                            CalcButton(
                              text: 'LCM',
                                fontSize: 16,
                                backgroundColor: Colors.black87,
                                onPressed: () {
                                  setState(() {
                                    logic.input(' LCM ');
                                  });
                                }
                            ),

                            CalcButton(
                              text: 'HCF',
                                fontSize: 16,
                                backgroundColor: Colors.black87,
                                onPressed: () {
                                  setState(() {
                                    logic.input(' HCF ');
                                  });
                                }
                            ),

                            CalcButton(
                              text: 'HIST',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: showHistory,
                            ),
                          ],
                        ),

                        Row(
                          children: [

                            CalcButton(
                              text: '%',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: () => tap('%'),
                            ),

                            CalcButton(
                              text: 'y√x',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: () {
                                setState(() {
                                  logic.input(' y√x ');
                                });
                              },
                            ),

                            CalcButton(
                              text: 'π',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: () => tap('π'),
                            ),

                            CalcButton(
                              text: '(',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: () => tap('('),
                            ),

                            CalcButton(
                              text: ')',
                              fontSize: 16,
                              backgroundColor: Colors.black87,
                              onPressed: () => tap(')'),
                            ),
                          ],
                        ),



                        // ROW 4
                        Row(
                          children: [
                            CalcButton(text: '7',
                                fontSize: 18,
                                backgroundColor: Colors.blueGrey,
                                onPressed: () => tap('7')),
                            CalcButton(text: '8',
                                fontSize: 18,
                                backgroundColor: Colors.blueGrey,
                                onPressed: () => tap('8')),
                            CalcButton(text: '9',
                                fontSize: 18,
                                backgroundColor: Colors.blueGrey,
                                onPressed: () => tap('9')),
                            CalcButton(
                              text: '÷',
                              backgroundColor: Colors.deepOrange,
                              onPressed: () => tap('÷'),
                            ),

                          ],
                        ),

                        // ROW 5
                        Row(
                          children: [
                            CalcButton(text: '4',
                                fontSize: 18,
                                backgroundColor: Colors.blueGrey,
                                onPressed: () => tap('4')),
                            CalcButton(text: '5',
                                fontSize: 18,
                                backgroundColor: Colors.blueGrey,
                                onPressed: () => tap('5')),
                            CalcButton(text: '6',
                                fontSize: 18,
                                backgroundColor: Colors.blueGrey,
                                onPressed: () => tap('6')),
                            CalcButton(
                              text: '×',
                              backgroundColor: Colors.deepOrange,
                              onPressed: () => tap('×'),
                            ),
                          ],
                        ),

                        // ROW 6
                        Row(
                          children: [
                            CalcButton(text: '1',
                                fontSize: 18,
                                backgroundColor: Colors.blueGrey,
                                onPressed: () => tap('1')),
                            CalcButton(text: '2',
                                fontSize: 18,
                                backgroundColor: Colors.blueGrey,
                                onPressed: () => tap('2')),
                            CalcButton(text: '3',
                                fontSize: 18,
                                backgroundColor: Colors.blueGrey,
                                onPressed: () => tap('3')),
                            CalcButton(
                              text: '-',
                              backgroundColor: Colors.deepOrange,
                              onPressed: () => tap('-'),
                            ),
                          ],
                        ),

                        // ROW 7
                        Row(
                          children: [
                            CalcButton(text: '0',
                                fontSize: 18,
                                backgroundColor: Colors.blueGrey,
                                onPressed: () => tap('0')),
                            CalcButton(text: '.',
                                fontSize: 18,
                                backgroundColor: Colors.blueGrey,
                                onPressed: () => tap('.')),
                            CalcButton(
                              text: '=',
                              backgroundColor: Colors.green,
                              onPressed: calculate,
                            ),
                            CalcButton(
                              text: '+',
                              backgroundColor: Colors.deepOrange,
                              onPressed: () => tap('+'),
                            ),

                          ],
                        ),
                      ],

                      // MODE button always visible at bottom in BASE-N
                      if (logic.currentMode == CalcMode.baseN)
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Row(
                            children: [
                              CalcButton(
                                text: 'MODE',
                                backgroundColor: Colors.blueGrey,
                                onPressed: openModeDialog,
                              ),
                              CalcButton(
                                text: 'SHIFT',
                                backgroundColor: Colors.orange,
                                onPressed: () => setState(() => shiftOn = !shiftOn),
                              ),
                              CalcButton(
                                text: 'BASE',
                                backgroundColor: Colors.teal,
                                onPressed: openBaseNDialog,
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}