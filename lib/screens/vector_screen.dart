import 'package:flutter/material.dart';
import 'dart:math';

class VectorScreen extends StatefulWidget {
  const VectorScreen({super.key});

  @override
  State<VectorScreen> createState() => _VectorScreenState();
}

class _VectorScreenState extends State<VectorScreen> {

  bool is3D = true;

  String selectedVector = 'A';

  List<double> vectorA = [0, 0, 0];
  List<double> vectorB = [0, 0, 0];
  List<double> vectorC = [0, 0, 0];
  String result = '';
  bool showKeypad = true;
  String currentComponent = 'X';

  String inputBuffer = '';
  List<double> lastVectorResult = [0, 0, 0];
  bool resultIsVector = false;

  final TextEditingController xController =
  TextEditingController();

  final TextEditingController yController =
  TextEditingController();

  final TextEditingController zController =
  TextEditingController();


  void addVectors() {

    List<double> res = [

      vectorA[0] + vectorB[0],

      vectorA[1] + vectorB[1],

      vectorA[2] + vectorB[2],
    ];

    setState(() {

      result = vectorText(res);

      lastVectorResult = res;

      resultIsVector = true;

      showKeypad = false;
    });
  }


  void dotProduct() {

    double res =

        vectorA[0] * vectorB[0] +

            vectorA[1] * vectorB[1] +

            vectorA[2] * vectorB[2];

    setState(() {
      result = res.toString();
      resultIsVector = false;
      showKeypad = false;
    });
  }


  Widget operationTile({
    required String text,
    required VoidCallback onTap,
    double fontSize = 18,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.orange,
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  String vectorText(List<double> vector) {

    if (!is3D) {

      return '(${formatNumber(vector[0])}, '
          '${formatNumber(vector[1])})';
    }

    return '(${formatNumber(vector[0])}, '
        '${formatNumber(vector[1])}, '
        '${formatNumber(vector[2])})';
  }

  void keypadInput(String value) {

    setState(() {

      inputBuffer += value;

    });
  }

  void saveComponent() {

    double value =
        double.tryParse(inputBuffer) ?? 0;

    List<double> vector;

    if (selectedVector == 'A') {

      vector = vectorA;

    } else if (selectedVector == 'B') {

      vector = vectorB;

    } else {

      vector = vectorC;
    }

    if (currentComponent == 'X') {

      vector[0] = value;

      currentComponent = 'Y';

    } else if (currentComponent == 'Y') {

      vector[1] = value;

      if (!is3D) {

        vector[2] = 0;

        currentComponent = 'X';

      } else {

        currentComponent = 'Z';
      }

    } else {

      vector[2] = value;

      currentComponent = 'X';
    }

    inputBuffer = '';

    setState(() {});
  }

  void backspace() {

    if (inputBuffer.isEmpty) return;

    setState(() {

      inputBuffer =
          inputBuffer.substring(
            0,
            inputBuffer.length - 1,
          );
    });
  }

  void clearInput() {

    setState(() {

      inputBuffer = '';
    });
  }

  void toggleSign() {

    setState(() {

      if (inputBuffer.isEmpty) {

        inputBuffer = '-';

        return;
      }

      if (inputBuffer.startsWith('-')) {

        inputBuffer =
            inputBuffer.substring(1);

      } else {

        inputBuffer =
        '-$inputBuffer';
      }
    });
  }

  String formatNumber(double value) {
    if (value == value.toInt()) {
      return value.toInt().toString();
    }

    return value.toString();
  }

  void subtractVectors() {

    List<double> resultVector = [

      vectorA[0] - vectorB[0],

      vectorA[1] - vectorB[1],

      vectorA[2] - vectorB[2],
    ];

    setState(() {

      result = vectorText(
        resultVector,
      );

      lastVectorResult =
          resultVector;

      resultIsVector = true;

      showKeypad = false;
    });
  }

  void magnitudeA() {

    double mag = sqrt(

        vectorA[0] * vectorA[0] +

            vectorA[1] * vectorA[1] +

            vectorA[2] * vectorA[2]
    );

    setState(() {

      result =
          mag.toStringAsFixed(6);

      resultIsVector = false;

      showKeypad = false;
    });
  }

  void magnitudeB() {

    double mag = sqrt(

        vectorB[0] * vectorB[0] +

            vectorB[1] * vectorB[1] +

            vectorB[2] * vectorB[2]
    );

    setState(() {

      result =
          mag.toStringAsFixed(6);

      resultIsVector = false;

      showKeypad = false;
    });
  }

  void magnitudeC() {

    double mag = sqrt(

        vectorC[0] * vectorC[0] +

            vectorC[1] * vectorC[1] +

            vectorC[2] * vectorC[2]
    );

    setState(() {

      result =
          mag.toStringAsFixed(6);

      resultIsVector = false;

      showKeypad = false;
    });
  }

  void crossProduct() {

    List<double> res = [

      vectorA[1] * vectorB[2] -
          vectorA[2] * vectorB[1],

      vectorA[2] * vectorB[0] -
          vectorA[0] * vectorB[2],

      vectorA[0] * vectorB[1] -
          vectorA[1] * vectorB[0],
    ];

    setState(() {

      result = vectorText(res);

      lastVectorResult = res;

      resultIsVector = true;

      showKeypad = false;
    });
  }

  void storeResultInC() {

    if (!resultIsVector) {

      setState(() {

        result =
        'Cannot store scalar result';
      });

      return;
    }

    setState(() {

      vectorC =
      List<double>.from(
        lastVectorResult,
      );

      result =
      'Stored in VctC';
    });
  }

  void unitVectorA() {

    double mag = sqrt(

        vectorA[0] * vectorA[0] +

            vectorA[1] * vectorA[1] +

            vectorA[2] * vectorA[2]
    );

    if (mag == 0) return;

    List<double> res = [

      vectorA[0] / mag,

      vectorA[1] / mag,

      vectorA[2] / mag,
    ];

    setState(() {

      result = vectorText(res);

      lastVectorResult = res;

      resultIsVector = true;

      showKeypad = false;
    });
  }

  void angleAB() {

    double dot =

        vectorA[0] * vectorB[0] +

            vectorA[1] * vectorB[1] +

            vectorA[2] * vectorB[2];

    double magA = sqrt(

        vectorA[0] * vectorA[0] +

            vectorA[1] * vectorA[1] +

            vectorA[2] * vectorA[2]
    );

    double magB = sqrt(

        vectorB[0] * vectorB[0] +

            vectorB[1] * vectorB[1] +

            vectorB[2] * vectorB[2]
    );

    if (magA == 0 || magB == 0) return;

    double angle = acos(
        dot / (magA * magB)
    );

    angle =
        angle * 180 / pi;

    setState(() {

      result =
      '${angle.toStringAsFixed(2)}°';

      resultIsVector = false;

      showKeypad = false;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('VECTOR'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [

            Row(
              children: [

                Expanded(
                  child: ElevatedButton(
                    onPressed: () {

                      setState(() {

                        is3D = false;

                        currentComponent = 'X';

                        vectorA[2] = 0;
                        vectorB[2] = 0;
                        vectorC[2] = 0;
                      });
                    },
                    child: Text(
                      '2D',
                      style: TextStyle(
                        color: is3D
                            ? Colors.white
                            : Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                      is3D ? Colors.black : Colors.white,
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        is3D = true;
                      });
                    },
                    child: Text(
                      '3D',
                      style: TextStyle(
                        color: is3D
                            ? Colors.black
                            : Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                      is3D ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ],
            ),


            const SizedBox(height: 10),

            Row(
              children: [

                Expanded(
                  child: ElevatedButton(
                    onPressed: () {

                      setState(() {

                        showKeypad = true;

                        selectedVector = 'A';

                        currentComponent = 'X';

                        inputBuffer = '';

                      });
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                      selectedVector == 'A'
                          ? Colors.orange
                          : Colors.black,
                    ),

                    child: Text(
                      'VctA',
                      style: TextStyle(
                        color:
                        selectedVector == 'A'
                            ? Colors.black
                            : Colors.orange,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: ElevatedButton(
                    onPressed: () {

                      setState(() {

                        showKeypad = true;

                        selectedVector = 'B';

                        currentComponent = 'X';

                        inputBuffer = '';

                      });
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                      selectedVector == 'B'
                          ? Colors.orange
                          : Colors.black,
                    ),

                    child: Text(
                      'VctB',
                      style: TextStyle(
                        color:
                        selectedVector == 'B'
                            ? Colors.black
                            : Colors.orange,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),

                Expanded(
                  child: ElevatedButton(
                    onPressed: () {

                      setState(() {

                        showKeypad = true;

                        selectedVector = 'C';

                        currentComponent = 'X';

                        inputBuffer = '';

                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                      selectedVector == 'C'
                          ? Colors.orange
                          : Colors.black,
                    ),

                    child: Text(
                      'VctC',
                      style: TextStyle(
                        color:
                        selectedVector == 'C'
                            ? Colors.black
                            : Colors.orange,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            const Text(
              'Stored Vectors',
              style: TextStyle(
                color: Colors.orange,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [

                      const Text('VctA'),

                      Text(
                        vectorText(vectorA),
                      ),
                    ],
                  ),

                  const Divider(),

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [

                      const Text('VctB'),

                      Text(
                        vectorText(vectorB),
                      ),
                    ],
                  ),

                  const Divider(),

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [

                      const Text('VctC'),

                      Text(
                        vectorText(vectorC),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),

              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(12),
              ),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Text(
                    'Editing : Vct$selectedVector',
                    style: const TextStyle(
                      color: Colors.orange,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    'Component : $currentComponent',
                  ),

                  const SizedBox(height: 5),

                  Text(
                    inputBuffer.isEmpty
                        ? '0'
                        : inputBuffer,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            GridView.count(
              crossAxisCount: 5,
              childAspectRatio: 1.2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              children: [

                operationTile(
                  text: 'A+B',
                  fontSize: 14,
                  onTap: addVectors,
                ),

                operationTile(
                  text: 'A-B',
                  fontSize: 14,
                  onTap: subtractVectors,
                ),

                operationTile(
                  text: 'A·B',
                  fontSize: 14,
                  onTap: dotProduct,
                ),

                operationTile(
                  text: 'A×B',
                  fontSize: 14,
                  onTap: crossProduct,
                ),

                operationTile(
                  text: '|A|',
                  fontSize: 14,
                  onTap: magnitudeA,
                ),

                operationTile(
                  text: '|B|',
                  fontSize: 14,
                  onTap: magnitudeB,
                ),

                operationTile(
                  text: '|C|',
                  fontSize: 14,
                  onTap: magnitudeC,
                ),

                operationTile(
                  text: 'Unit',
                  fontSize: 14,
                  onTap: unitVectorA,
                ),

                operationTile(
                  text: 'Ang',
                  fontSize: 14,
                  onTap: angleAB,
                ),

                operationTile(
                  text: 'C←R',
                  fontSize: 14,
                  onTap: storeResultInC,
                ),
              ],
            ),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 22,
              ),

              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius:
                BorderRadius.circular(16),
              ),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  const Text(
                    'Result',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    result.isEmpty
                        ? 'No Result'
                        : result,
                    style: const TextStyle(
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),

            if (showKeypad)

              GridView.count(

                crossAxisCount: 5,

                shrinkWrap: true,

                physics:
                const NeverScrollableScrollPhysics(),

                crossAxisSpacing: 8,

                mainAxisSpacing: 8,

                children: [

                  operationTile(
                    text: '7',
                    onTap: () => keypadInput('7'),
                  ),

                  operationTile(
                    text: '8',
                    onTap: () => keypadInput('8'),
                  ),

                  operationTile(
                    text: '9',
                    onTap: () => keypadInput('9'),
                  ),

                  operationTile(
                    text: '⌫',
                    onTap: backspace,
                  ),

                  operationTile(
                    text: 'CLR',
                    fontSize: 14,
                    onTap: clearInput,
                  ),

                  operationTile(
                    text: '4',
                    onTap: () => keypadInput('4'),
                  ),

                  operationTile(
                    text: '5',
                    onTap: () => keypadInput('5'),
                  ),

                  operationTile(
                    text: '6',
                    onTap: () => keypadInput('6'),
                  ),

                  operationTile(
                    text: '±',
                    onTap: toggleSign,
                  ),

                  operationTile(
                    text: '.',
                    onTap: () => keypadInput('.'),
                  ),

                  operationTile(
                    text: '1',
                    onTap: () => keypadInput('1'),
                  ),

                  operationTile(
                    text: '2',
                    onTap: () => keypadInput('2'),
                  ),

                  operationTile(
                    text: '3',
                    onTap: () => keypadInput('3'),
                  ),

                  operationTile(
                    text: '(',
                    onTap: () => keypadInput('('),
                  ),

                  operationTile(
                    text: ')',
                    onTap: () => keypadInput(')'),
                  ),

                  operationTile(
                    text: '0',
                    onTap: () => keypadInput('0'),
                  ),

                  operationTile(
                    text: '-',
                    onTap: () => keypadInput('-'),
                  ),

                  operationTile(
                    text: 'ENTER',
                    fontSize: 14,
                    onTap: saveComponent,
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}