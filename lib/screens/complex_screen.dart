import 'package:flutter/material.dart';
import '../logic/complex_logic.dart';

class ComplexScreen extends StatefulWidget {
  const ComplexScreen({super.key});

  @override
  State<ComplexScreen> createState() =>
      _ComplexScreenState();
}

class _ComplexScreenState
    extends State<ComplexScreen> {

  String expression = '';
  String result = '0';

  final TextEditingController
  expressionController =
  TextEditingController();

  void calculateComplex() {
    try {

      ComplexNumber answer =
      ComplexEvaluator.evaluate(
        expressionController.text,
      );

      setState(() {
        result = answer.format();
      });

    } catch (e) {

      setState(() {
        result = 'Error';
      });
    }
  }

  void calculatePolar() {

    try {

      ComplexNumber z =
      ComplexEvaluator
          .parseComplex(
        expressionController.text,
      );

      setState(() {
        result = z.polarForm();
      });

    } catch (e) {

      setState(() {
        result = 'Error';
      });
    }
  }

  void onKeyTap(String value) {

    final text =
        expressionController.text;

    final selection =
        expressionController.selection;

    final newText =
    text.replaceRange(
      selection.start,
      selection.end,
      value,
    );

    expressionController.text =
        newText;

    expressionController.selection =
        TextSelection.collapsed(
          offset:
          selection.start +
              value.length,
        );

    setState(() {});
  }

  void clearAll() {

    expressionController.clear();

    setState(() {

      expression = '';

      result = '0';
    });
  }

  void deleteLast() {

    final text = expressionController.text;

    final selection =
        expressionController.selection;

    if (selection.start <= 0) {
      return;
    }

    final newText = text.replaceRange(
      selection.start - 1,
      selection.start,
      '',
    );

    expressionController.text = newText;

    expressionController.selection =
        TextSelection.collapsed(
          offset: selection.start - 1,
        );

    setState(() {});
  }

  void calculateArg() {

    try {

      ComplexNumber z =
      ComplexEvaluator.parseComplex(
        expressionController.text,
      );

      setState(() {

        result =
        '${z.argumentDegrees().toStringAsFixed(6)}°';
      });

    } catch (e) {

      setState(() {

        result = 'Error';
      });
    }
  }

  void calculateConjugate() {

    try {

      ComplexNumber z =
      ComplexEvaluator.parseComplex(
        expressionController.text,
      );

      ComplexNumber answer =
      z.conjugate();

      setState(() {

        result = answer.format();
      });

    } catch (e) {

      setState(() {

        result = 'Error';
      });
    }
  }

  void swapRealImaginary() {

    try {

      ComplexNumber z =
      ComplexEvaluator.parseComplex(
        expressionController.text,
      );

      ComplexNumber answer =
      z.swapReIm();

      setState(() {

        result = answer.format();
      });

    } catch (e) {

      setState(() {

        result = 'Error';
      });
    }
  }

  void calculateAbs() {
    try {

      ComplexNumber z =
      ComplexEvaluator.parseComplex(
        expressionController.text,
      );

      setState(() {
        result =
            z.modulus().toStringAsFixed(6);
      });

    } catch (e) {

      setState(() {
        result = 'Error';
      });
    }
  }

  Future<int?> askPower() async {

    TextEditingController controller =
    TextEditingController();

    return await showDialog<int>(

      context: context,

      builder: (context) {

        return AlertDialog(

          title: const Text(
            'Enter n',
          ),

          content: TextField(
            controller: controller,
            keyboardType:
            TextInputType.number,
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'Cancel',
              ),
            ),

            TextButton(
              onPressed: () {

                Navigator.pop(
                  context,
                  int.tryParse(
                    controller.text,
                  ),
                );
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

  Future<void> calculatePower() async {

    try {

      int? n = await askPower();

      if (n == null) {
        return;
      }

      ComplexNumber z =
      ComplexEvaluator.parseComplex(
        expressionController.text,
      );

      print('z = ${z.format()}');
      print('n = $n');

      ComplexNumber answer =
      z.power(n);

      print('answer = ${answer.format()}');

      setState(() {
        result = answer.format();
      });

    } catch (e) {

      print(e);

      setState(() {
        result = 'Error';
      });
    }
  }

  Future<void> calculateRoots() async {

    try {

      int? n = await askPower();

      if (n == null || n <= 0) {
        return;
      }

      ComplexNumber z =
      ComplexEvaluator.parseComplex(
        expressionController.text,
      );

      List<ComplexNumber> roots =
      z.roots(n);

      String output = '';

      for (int i = 0;
      i < roots.length;
      i++) {

        output +=
        'Root ${i + 1}: '
            '${roots[i].format()}\n';
      }

      setState(() {
        result = output;
      });

    } catch (e) {

      setState(() {
        result = 'Error';
      });
    }
  }

  Future<void> calculateRectangular()
  async {

    TextEditingController r =
    TextEditingController();

    TextEditingController angle =
    TextEditingController();

    await showDialog(

      context: context,

      builder: (_) {

        return AlertDialog(

          title:
          const Text('Rec'),

          content: Column(

            mainAxisSize:
            MainAxisSize.min,

            children: [

              TextField(
                controller: r,
                decoration:
                const InputDecoration(
                  labelText: 'r',
                ),
              ),

              TextField(
                controller: angle,
                decoration:
                const InputDecoration(
                  labelText: 'θ',
                ),
              ),
            ],
          ),

          actions: [

            TextButton(

              onPressed: () {

                ComplexNumber z =
                ComplexNumber
                    .fromPolar(

                  double.parse(r.text),

                  double.parse(
                      angle.text),
                );

                setState(() {

                  result =
                      z.format();
                });

                Navigator.pop(
                    context);
              },

              child:
              const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void calculateEuler() {

    try {

      ComplexNumber z =
      ComplexEvaluator
          .parseComplex(
        expressionController.text,
      );

      setState(() {

        result =
            z.eulerForm();
      });

    } catch (_) {

      result = 'Error';
    }
  }

  Widget buildButton(
      String text,
      VoidCallback onPressed,
      ) {
    return SizedBox(
      width: 60,
      height: 60,

      child: ElevatedButton(
        onPressed: onPressed,

        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,

          shape: RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(12),
          ),
        ),

        child: Text(
          text,
          style: const TextStyle(
            fontSize: 18,
            color: Colors.orange,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    expressionController.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      const Color(0xFF1A1A2E),

      appBar: AppBar(
        title: const Text(
          'COMPLEX',
        ),
      ),

      body: Padding(

        padding:
        const EdgeInsets.all(16),

        child: Column(

          children: [

            Container(

              height: 120,
              width: double.infinity,

              padding: const EdgeInsets.all(12),

              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(16),
              ),

              child: Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  const Text(
                    'Expression',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Expanded(
                    child: TextField(

                      controller:
                      expressionController,

                      readOnly: true,

                      showCursor: true,

                      decoration:
                      const InputDecoration(
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding:
                        EdgeInsets.zero,
                      ),

                      style: const TextStyle(
                        fontSize: 22,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            Container(

              height: 120,
              width: double.infinity,

              padding:
              const EdgeInsets.all(12),

              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius:
                BorderRadius.circular(
                  16,
                ),
              ),

              child: Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  const Text(
                    'Result',
                    style: TextStyle(
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 8,
                  ),

                  Expanded(
                    child:
                    SingleChildScrollView(
                      child: Text(
                        result,

                        style:
                        const TextStyle(
                          fontSize: 26,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 5),

            GridView.count(

              shrinkWrap: true,

              physics:
              const NeverScrollableScrollPhysics(),

              crossAxisCount: 3,

              childAspectRatio: 3,

              crossAxisSpacing: 10,

              mainAxisSpacing: 10,

              children: [

                buildButton(
                  'conj',
                  calculateConjugate,
                ),

                buildButton(
                  'Abs',
                  calculateAbs,
                ),

                buildButton(
                  'arg',
                  calculateArg,
                ),

                buildButton(
                  'Re⇄Im',
                  swapRealImaginary,
                ),

                buildButton(
                  'zⁿ',
                      () => calculatePower(),
                ),

                buildButton(
                  'n√z',
                      () => calculateRoots(),
                ),

                buildButton(
                  'Pol',
                  calculatePolar,
                ),

                buildButton(
                  'Rec',
                  calculateRectangular,
                ),

                buildButton(
                  'Euler',
                  calculateEuler,
                ),
              ],
            ),


            Expanded(

              child: GridView.count(

                physics:
                const NeverScrollableScrollPhysics(),

                crossAxisCount: 5,

                crossAxisSpacing: 5,

                mainAxisSpacing: 5,

                children: [

                  buildButton(
                    '7',
                        () => onKeyTap('7'),
                  ),

                  buildButton(
                    '8',
                        () => onKeyTap('8'),
                  ),

                  buildButton(
                    '9',
                        () => onKeyTap('9'),
                  ),

                  buildButton(

                    '⌫',
                    deleteLast,
                  ),

                  buildButton(
                    'AC',
                    clearAll,
                  ),

                  buildButton(
                    '4',
                        () => onKeyTap('4'),
                  ),

                  buildButton(
                    '5',
                        () => onKeyTap('5'),
                  ),

                  buildButton(
                    '6',
                        () => onKeyTap('6'),
                  ),

                  buildButton(
                    '+',
                        () => onKeyTap('+'),
                  ),

                  buildButton(
                    '-',
                        () => onKeyTap('-'),
                  ),

                  buildButton(
                    '1',
                        () => onKeyTap('1'),
                  ),

                  buildButton(
                    '2',
                        () => onKeyTap('2'),
                  ),

                  buildButton(
                    '3',
                        () => onKeyTap('3'),
                  ),

                  buildButton(
                    '×',
                        () => onKeyTap('×'),
                  ),

                  buildButton(
                    '÷',
                        () => onKeyTap('÷'),
                  ),

                  buildButton(
                    '0',
                        () => onKeyTap('0'),
                  ),

                  buildButton(
                    '.',
                        () => onKeyTap('.'),
                  ),

                  buildButton(
                    'i',
                        () => onKeyTap('i'),
                  ),

                  buildButton(
                    '(',
                        () => onKeyTap('('),
                  ),

                  buildButton(
                    ')',
                        () => onKeyTap(')'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 5),

            Row(
              children: [
                Expanded(
                  child: buildButton(
                    'π',
                        () => onKeyTap('π'),
                  ),
                ),

                const SizedBox(width: 5),

                Expanded(
                  child: buildButton(
                    '∠',
                        () => onKeyTap('∠'),
                  ),
                ),

                const SizedBox(width: 5),

                Expanded(
                  flex: 3,
                  child: buildButton(
                    '=',
                    calculateComplex,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 5),
          ],
        ),
      ),
    );
  }
}