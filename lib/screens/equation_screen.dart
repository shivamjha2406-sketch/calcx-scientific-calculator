import 'package:flutter/material.dart';
import 'dart:math' as math;

class EquationScreen extends StatefulWidget {
  final int equationType;

  const EquationScreen({
    super.key,
    required this.equationType,
  });

  @override
  State<EquationScreen> createState() => _EquationScreenState();
}

class _EquationScreenState extends State<EquationScreen> {
  List<String> coeffs =
  List.generate(12, (_) => '0');

  int selectedIndex = 0;

  String result = '';

  Widget coefficientBox(
      String label,
      int index,
      ) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 40,
          height: 35,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selectedIndex == index
                ? Colors.orange
                : Colors.grey.shade800,
            borderRadius:
            BorderRadius.circular(8),
          ),
          child: Text(
            coeffs[index],
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight:
              FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  void solveQuadratic() {
    double a =
        double.tryParse(coeffs[0]) ?? 0;

    double b =
        double.tryParse(coeffs[1]) ?? 0;

    double c =
        double.tryParse(coeffs[2]) ?? 0;

    double discriminant =
        b * b - 4 * a * c;

    if (discriminant < 0) {
      setState(() {
        result = 'No Real Roots';
      });
      return;
    }

    double x1 =
        (-b +
            math.sqrt(
                discriminant)) /
            (2 * a);

    double x2 =
        (-b -
            math.sqrt(
                discriminant)) /
            (2 * a);

    setState(() {
      result =
      'x₁ = $x1\nx₂ = $x2';
    });
  }

  void solveCubic() {

    double a =
        double.tryParse(coeffs[0]) ?? 0;

    double b =
        double.tryParse(coeffs[1]) ?? 0;

    double c =
        double.tryParse(coeffs[2]) ?? 0;

    double d =
        double.tryParse(coeffs[3]) ?? 0;

    List<double> roots = [];

    for (double x = -100;
    x <= 100;
    x += 0.001) {

      double value =
          a * x * x * x +
              b * x * x +
              c * x +
              d;

      if (value.abs() < 0.0001) {

        bool exists = false;

        for (double r in roots) {

          if ((r - x).abs() < 0.01) {
            exists = true;
            break;
          }
        }

        if (!exists) {
          roots.add(x);
        }
      }
    }

    setState(() {

      if (roots.isEmpty) {

        result =
        'No Real Root Found';

      } else {

        result = roots
            .map(
              (e) =>
          'x = ${e.toStringAsFixed(4)}',
        )
            .join('\n');
      }
    });
  }

  void solveLinear2() {
    double a =
        double.tryParse(coeffs[0]) ?? 0;

    double b =
        double.tryParse(coeffs[1]) ?? 0;

    double c =
        double.tryParse(coeffs[2]) ?? 0;

    double d =
        double.tryParse(coeffs[3]) ?? 0;

    double e =
        double.tryParse(coeffs[4]) ?? 0;

    double f =
        double.tryParse(coeffs[5]) ?? 0;

    double det =
        a * e - b * d;

    if (det == 0) {
      setState(() {
        result =
        'No Unique Solution';
      });
      return;
    }

    double x =
        (c * e - b * f) / det;

    double y =
        (a * f - c * d) / det;

    setState(() {
      result =
      'X = $x\nY = $y';
    });
  }

  void solveLinear3() {

    double a = double.tryParse(coeffs[0]) ?? 0;
    double b = double.tryParse(coeffs[1]) ?? 0;
    double c = double.tryParse(coeffs[2]) ?? 0;
    double d = double.tryParse(coeffs[3]) ?? 0;

    double e = double.tryParse(coeffs[4]) ?? 0;
    double f = double.tryParse(coeffs[5]) ?? 0;
    double g = double.tryParse(coeffs[6]) ?? 0;
    double h = double.tryParse(coeffs[7]) ?? 0;

    double i = double.tryParse(coeffs[8]) ?? 0;
    double j = double.tryParse(coeffs[9]) ?? 0;
    double k = double.tryParse(coeffs[10]) ?? 0;
    double l = double.tryParse(coeffs[11]) ?? 0;

    double det =
        a * (f * k - g * j) -
            b * (e * k - g * i) +
            c * (e * j - f * i);

    if (det == 0) {
      setState(() {
        result = 'No Unique Solution';
      });
      return;
    }

    double dx =
        d * (f * k - g * j) -
            b * (h * k - g * l) +
            c * (h * j - f * l);

    double dy =
        a * (h * k - g * l) -
            d * (e * k - g * i) +
            c * (e * l - h * i);

    double dz =
        a * (f * l - h * j) -
            b * (e * l - h * i) +
            d * (e * j - f * i);

    double x = dx / det;
    double y = dy / det;
    double z = dz / det;

    setState(() {
      result =
      'X = ${x.toStringAsFixed(4)}\n'
          'Y = ${y.toStringAsFixed(4)}\n'
          'Z = ${z.toStringAsFixed(4)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xFF1A1A2E),

      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text('EQN'),
      ),
      body: SingleChildScrollView(
        padding:
        const EdgeInsets.all(16),

        child: Column(
          children: [
            Text(
              widget.equationType == 1
                  ? 'aX + bY = c'
                  : widget.equationType == 2
                  ? 'aX + bY + cZ = d'
                  : widget.equationType ==
                  3
                  ? 'aX² + bX + c = 0'
                  : 'aX³ + bX² + cX + d = 0',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 40),

            if (widget.equationType == 3)
              Row(
                mainAxisAlignment:
                MainAxisAlignment
                    .spaceEvenly,
                children: [
                  coefficientBox(
                      'a', 0),
                  coefficientBox(
                      'b', 1),
                  coefficientBox(
                      'c', 2),
                ],
              ),

            if (widget.equationType == 4)
              Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceEvenly,
                children: [
                  coefficientBox('a', 0),
                  coefficientBox('b', 1),
                  coefficientBox('c', 2),
                  coefficientBox('d', 3),
                ],
              ),

            if (widget.equationType == 1)
              Column(
                children: [
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment
                        .spaceEvenly,
                    children: [
                      coefficientBox(
                          'a', 0),
                      coefficientBox(
                          'b', 1),
                      coefficientBox(
                          'c', 2),
                    ],
                  ),


                  const SizedBox(
                      height: 20),

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment
                        .spaceEvenly,
                    children: [
                      coefficientBox(
                          'd', 3),
                      coefficientBox(
                          'e', 4),
                      coefficientBox(
                          'f', 5),
                    ],
                  ),
                ],
              ),

            if (widget.equationType == 2)
              Column(
                children: [
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceEvenly,
                    children: [
                      coefficientBox('a', 0),
                      coefficientBox('b', 1),
                      coefficientBox('c', 2),
                      coefficientBox('d', 3),
                    ],
                  ),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceEvenly,
                    children: [
                      coefficientBox('e', 4),
                      coefficientBox('f', 5),
                      coefficientBox('g', 6),
                      coefficientBox('h', 7),
                    ],
                  ),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceEvenly,
                    children: [
                      coefficientBox('i', 8),
                      coefficientBox('j', 9),
                      coefficientBox('k', 10),
                      coefficientBox('l', 11),
                    ],
                  ),
                ],
              ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment:
              MainAxisAlignment
                  .center,
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      if (selectedIndex >
                          0) {
                        selectedIndex--;
                      }
                    });
                  },
                  icon: const Icon(
                    Icons.arrow_left,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    int maxIndex;

                    if (widget.equationType == 1) {
                      maxIndex = 5;
                    } else if (widget.equationType == 2) {
                      maxIndex = 11;
                    } else if (widget.equationType == 4) {
                      maxIndex = 3;
                    } else {
                      maxIndex = 2;
                    }

                    setState(() {
                      if (selectedIndex <
                          maxIndex) {
                        selectedIndex++;
                      }
                    });
                  },
                  icon: const Icon(
                    Icons.arrow_right,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ...List.generate(
                  10,
                      (i) =>
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            if (coeffs[
                            selectedIndex] ==
                                '0') {
                              coeffs[
                              selectedIndex] =
                                  i.toString();
                            } else {
                              coeffs[selectedIndex] +=
                                  i.toString();
                            }
                          });
                        },
                        child:
                        Text('$i'),
                      ),
                ),

                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      if (!coeffs[
                      selectedIndex]
                          .contains(
                          '.')) {
                        coeffs[selectedIndex] +=
                        '.';
                      }
                    });
                  },
                  child:
                  const Text('.'),
                ),

                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      if (coeffs[
                      selectedIndex]
                          .startsWith(
                          '-')) {
                        coeffs[
                        selectedIndex] =
                            coeffs[
                            selectedIndex]
                                .substring(
                                1);
                      } else {
                        coeffs[selectedIndex] =
                        '-${coeffs[selectedIndex]}';
                      }
                    });
                  },
                  child: const Text(
                      '(-)'),
                ),

                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      if (coeffs[
                      selectedIndex]
                          .length >
                          1) {
                        coeffs[
                        selectedIndex] =
                            coeffs[
                            selectedIndex]
                                .substring(
                              0,
                              coeffs[selectedIndex]
                                  .length -
                                  1,
                            );
                      } else {
                        coeffs[
                        selectedIndex] =
                        '0';
                      }
                    });
                  },
                  child: const Text(
                      'DEL'),
                ),

                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      coeffs[selectedIndex] =
                      '0';
                    });
                  },
                  child: const Text(
                      'CLR'),
                ),
              ],
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                if (widget.equationType == 1) {
                  solveLinear2();
                } else if (widget.equationType == 2) {
                  solveLinear3();
                } else if (widget.equationType == 3) {
                  solveQuadratic();
                }else if (widget.equationType == 4) {
                  solveCubic();
                }
              },
              child:
              const Text('SOLVE'),
            ),

            const SizedBox(height: 30),

            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(
                top: 10,
                bottom: 40,
              ),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                result,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}