import 'package:flutter/material.dart';
import 'dart:math';

class StatScreen extends StatefulWidget {
  const StatScreen({super.key});

  @override
  State<StatScreen> createState() => _StatScreenState();
}

class _StatScreenState extends State<StatScreen> {

  bool isTwoVar = false;

  double regressionA = 0;

  double regressionB = 0;

  bool showKeypad = true;

  String inputBuffer = '';

  String result = 'No Result';

  List<double> data = [];

  List<double> xData = [];

  List<double> yData = [];

  bool enteringX = true;

  void keypadInput(String value) {

    setState(() {

      inputBuffer += value;
    });
  }

  void backspace() {

    if (inputBuffer.isEmpty) {
      return;
    }

    setState(() {

      inputBuffer = inputBuffer.substring(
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

    if (inputBuffer.isEmpty) {
      return;
    }

    setState(() {

      if (inputBuffer.startsWith('-')) {

        inputBuffer =
            inputBuffer.substring(1);

      } else {

        inputBuffer =
        '-$inputBuffer';
      }
    });
  }

  void enterData() {

    if (inputBuffer.isEmpty) {
      return;
    }

    double value =
        double.tryParse(
          inputBuffer,
        ) ?? 0;

    setState(() {

      if (!isTwoVar) {

        data.add(value);

      } else {

        if (enteringX) {

          xData.add(value);

          enteringX = false;

        } else {

          yData.add(value);

          enteringX = true;
        }
      }

      inputBuffer = '';
    });
  }

  void deleteLastData() {

    setState(() {

      if (!isTwoVar) {

        if (data.isNotEmpty) {
          data.removeLast();
        }

      } else {

        if (yData.isNotEmpty) {

          yData.removeLast();

          enteringX = false;

        } else if (xData.isNotEmpty) {

          xData.removeLast();

          enteringX = true;
        }
      }
    });
  }

  void calculateN() {

    List<double> source =
    isTwoVar
        ? xData
        : data;
    setState(() {

      result = source.length.toString();

      showKeypad = false;
    });
  }

  void calculateSumX() {

    List<double> source =
    isTwoVar
        ? xData
        : data;

    double sum = 0;

    for (double value in source) {
      sum += value;
    }

    setState(() {

      result = sum.toString();

      showKeypad = false;
    });
  }

  void calculateSumX2() {

    List<double> source =
    isTwoVar
        ? xData
        : data;

    double sum = 0;

    for (double value in source) {
      sum += value * value;
    }

    setState(() {

      result = sum.toString();

      showKeypad = false;
    });
  }

  void calculateMean() {

    List<double> source =
    isTwoVar
        ? xData
        : data;

    if (source.isEmpty) return;

    double sum = 0;

    for (double value in source) {
      sum += value;
    }

    setState(() {

      result =
          (sum / source.length).toString();

      showKeypad = false;
    });
  }

  void calculateMin() {

    List<double> source =
    isTwoVar
        ? xData
        : data;

    if (source.isEmpty) return;

    double minValue = source[0];

    for (double value in source) {

      if (value < minValue) {
        minValue = value;
      }
    }

    setState(() {

      result = minValue.toString();

      showKeypad = false;
    });
  }

  void calculateMax() {

    List<double> source =
    isTwoVar
        ? xData
        : data;

    if (source.isEmpty) return;

    double maxValue = source[0];

    for (double value in source) {

      if (value > maxValue) {
        maxValue = value;
      }
    }

    setState(() {

      result = maxValue.toString();

      showKeypad = false;
    });
  }

  Widget keyButton(
      String text,
      VoidCallback onTap, {
        double fontSize = 18,
      }){
    return Padding(
      padding: const EdgeInsets.all(2),
      child: ElevatedButton(
        onPressed: onTap,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
            ),
          ),
        ),
      ),
    );
  }

  void calculateSigmaX() {

    List<double> source =
    isTwoVar
        ? xData
        : data;

    if (source.isEmpty) return;

    double mean = 0;

    for (double value in source) {
      mean += value;
    }

    mean = mean / source.length;

    double variance = 0;

    for (double value in source) {

      variance +=
          (value - mean) *
              (value - mean);
    }

    variance =
        variance / source.length;

    double sigma =
    sqrt(variance);

    setState(() {

      result =
          sigma.toStringAsFixed(6);

      showKeypad = false;
    });
  }

  void calculateSx() {

    List<double> source =
    isTwoVar
        ? xData
        : data;

    if (source.length < 2) return;

    double mean = 0;

    for (double value in source) {
      mean += value;
    }

    mean = mean / source.length;

    double variance = 0;

    for (double value in source) {

      variance +=
          (value - mean) *
              (value - mean);
    }

    variance =
        variance /
            (source.length - 1);

    double sx =
    sqrt(variance);

    setState(() {

      result =
          sx.toStringAsFixed(6);

      showKeypad = false;
    });
  }

  void calculateSumY() {

    if (yData.isEmpty) return;

    double sum = 0;

    for (double value in yData) {
      sum += value;
    }

    setState(() {

      result = sum.toStringAsFixed(6);

      showKeypad = false;
    });
  }
  void calculateMeanY() {

    if (yData.isEmpty) return;

    double sum = 0;

    for (double value in yData) {
      sum += value;
    }

    setState(() {

      result =
          (sum / yData.length)
              .toStringAsFixed(6);

      showKeypad = false;
    });
  }
  void calculateSigmaY() {

    if (yData.isEmpty) return;

    double mean = 0;

    for (double value in yData) {
      mean += value;
    }

    mean = mean / yData.length;

    double variance = 0;

    for (double value in yData) {

      variance +=
          (value - mean) *
              (value - mean);
    }

    variance =
        variance / yData.length;

    double sigma =
    sqrt(variance);

    setState(() {

      result =
          sigma.toStringAsFixed(6);

      showKeypad = false;
    });
  }

  void calculateSy() {

    if (yData.length < 2) return;

    double mean = 0;

    for (double value in yData) {
      mean += value;
    }

    mean = mean / yData.length;

    double variance = 0;

    for (double value in yData) {

      variance +=
          (value - mean) *
              (value - mean);
    }

    variance =
        variance /
            (yData.length - 1);

    double sy =
    sqrt(variance);

    setState(() {

      result =
          sy.toStringAsFixed(6);

      showKeypad = false;
    });
  }

  void calculateRegression() {

    if (xData.length < 2 ||
        yData.length < 2) {
      return;
    }

    int n = xData.length;

    double sumX = 0;
    double sumY = 0;
    double sumXY = 0;
    double sumX2 = 0;

    for (int i = 0; i < n; i++) {

      sumX += xData[i];

      sumY += yData[i];

      sumXY +=
          xData[i] * yData[i];

      sumX2 +=
          xData[i] * xData[i];
    }

    double denominator =
        n * sumX2 -
            sumX * sumX;

    if (denominator == 0) {

      setState(() {

        result =
        'Regression Undefined';

        showKeypad = false;
      });

      return;
    }

    regressionB =
        (n * sumXY -
            sumX * sumY) /
            denominator;

    regressionA =
        (sumY -
            regressionB * sumX) /
            n;

    setState(() {

      result =
      'a = ${regressionA.toStringAsFixed(4)}\n'
          'b = ${regressionB.toStringAsFixed(4)}';

      showKeypad = false;
    });
  }


  void calculateCorrelation() {

    if (xData.length < 2 ||
        yData.length < 2) {
      return;
    }

    int n = xData.length;

    double sumX = 0;
    double sumY = 0;
    double sumXY = 0;
    double sumX2 = 0;
    double sumY2 = 0;

    for (int i = 0; i < n; i++) {

      sumX += xData[i];

      sumY += yData[i];

      sumXY +=
          xData[i] * yData[i];

      sumX2 +=
          xData[i] * xData[i];

      sumY2 +=
          yData[i] * yData[i];
    }

    double numerator =
        n * sumXY -
            sumX * sumY;

    double denominator =
    sqrt(
      (n * sumX2 - sumX * sumX) *
          (n * sumY2 - sumY * sumY),
    );

    if (denominator == 0) {
      return;
    }

    double r =
        numerator / denominator;

    setState(() {

      result =
      'r = ${r.toStringAsFixed(6)}';

      showKeypad = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text('STAT'),
      ),

        body: SingleChildScrollView(
          child: Padding(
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

                        isTwoVar = false;
                      });
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                      !isTwoVar
                          ? Colors.white
                          : Colors.black,
                    ),

                    child: Text(
                      '1-Var',

                      style: TextStyle(
                        color:
                        !isTwoVar
                            ? Colors.black
                            : Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: ElevatedButton(

                    onPressed: () {

                      setState(() {

                        isTwoVar = true;
                      });
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                      isTwoVar
                          ? Colors.white
                          : Colors.black,
                    ),

                    child: Text(
                      '2-Var',

                      style: TextStyle(
                        color:
                        isTwoVar
                            ? Colors.black
                            : Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 5),

            Container(
              width: double.infinity,

              padding:
              const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius:
                BorderRadius.circular(10),
              ),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  const Text(
                    'Current Input',
                    style: TextStyle(
                      color: Colors.orange,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    inputBuffer.isEmpty
                        ? '0'
                        : inputBuffer,

                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                  if (isTwoVar)

                    Text(
                      enteringX
                          ? 'Entering X'
                          : 'Entering Y',

                      style: const TextStyle(
                        color: Colors.orange,
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 15),
            Container(
              height: 150,
              width: double.infinity,

              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(16),
              ),

              child: Column(
                children: [

                  Padding(
                    padding: const EdgeInsets.all(12),

                    child: Row(
                      children: [

                        const SizedBox(
                          width: 40,
                          child: Text('#'),
                        ),

                        const Expanded(
                          child: Text(
                            'X',
                            textAlign: TextAlign.end,
                          ),
                        ),

                        if (isTwoVar)

                          const Expanded(
                            child: Text(
                              'Y',
                              textAlign: TextAlign.end,
                            ),
                          ),
                      ],
                    ),
                  ),

                  const Divider(height: 1),

                  Expanded(
                    child: (
                        isTwoVar
                            ? xData.isEmpty
                            : data.isEmpty
                    )
                        ? const Center(
                      child: Text(
                        'No Data',
                      ),
                    )
                        : ListView.builder(
                      itemCount:
                      isTwoVar
                          ? xData.length
                          : data.length,

                      itemBuilder:
                          (context, index) {

                        return Padding(
                          padding:
                          const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),

                          child: Row(
                            children: [

                              SizedBox(
                                width: 40,
                                child: Text(
                                  '${index + 1}',
                                ),
                              ),

                              Expanded(
                                child: Text(
                                  isTwoVar
                                      ? xData[index].toString()
                                      : data[index].toString(),

                                  textAlign:
                                  TextAlign.end,
                                ),
                              ),

                              if (isTwoVar)

                                Expanded(
                                  child: Text(
                                    index < yData.length
                                        ? yData[index].toString()
                                        : '',

                                    textAlign:
                                    TextAlign.end,
                                  ),
                                ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),


            const SizedBox(height: 10),

            GridView.count(
              crossAxisCount: 4,

              shrinkWrap: true,

              physics:
              const NeverScrollableScrollPhysics(),

              childAspectRatio: 2,

              crossAxisSpacing: 8,

              mainAxisSpacing: 8,

              children: [

                keyButton(
                  'n',
                  calculateN,
                ),

                keyButton(
                  'Σx',
                  calculateSumX,
                ),

                keyButton(
                  'Σx²',
                  calculateSumX2,
                ),

                keyButton(
                  'x̄',
                  calculateMean,
                ),


                keyButton(
                  'Min',
                  calculateMin,
                  fontSize: 14,
                ),

                keyButton(
                  'Max',
                  calculateMax,
                  fontSize: 14,
                ),

                keyButton(
                  'σx',
                  calculateSigmaX,
                ),

                keyButton(
                  'sx',
                  calculateSx,
                ),

                keyButton(
                  'Σy',
                  calculateSumY,
                ),

                keyButton(
                  'ȳ',
                  calculateMeanY,
                ),

                keyButton(
                  'σy',
                  calculateSigmaY,
                ),

                keyButton(
                  'sy',
                  calculateSy,
                ),
              ],
            ),



            Row(
              children: [

                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        showKeypad = true;
                      });
                    },
                    child: const Text('EDIT'),
                  ),
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: ElevatedButton(
                    onPressed: calculateRegression,
                    child: const Text('a,b'),
                  ),
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: ElevatedButton(
                    onPressed: calculateCorrelation,
                    child: const Text(
                      'r',
                      style: TextStyle(
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),

            Container(
              width: double.infinity,

              padding:
              const EdgeInsets.all(16),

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
                      color: Colors.orange,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(result),
                ],
              ),
            ),

            const SizedBox(height: 10),


            if (showKeypad)

              GridView.count(

                crossAxisCount: 4,

                shrinkWrap: true,

                physics:
                const NeverScrollableScrollPhysics(),

                crossAxisSpacing: 8,

                mainAxisSpacing: 8,

                childAspectRatio: 1.8,

                children: [

                  keyButton(
                    '7',
                        () => keypadInput('7'),
                  ),

                  keyButton(
                    '8',
                        () => keypadInput('8'),
                  ),

                  keyButton(
                    '9',
                        () => keypadInput('9'),
                  ),

                  keyButton(
                    '⌫',
                    backspace,
                  ),

                  keyButton(
                    '4',
                        () => keypadInput('4'),
                  ),

                  keyButton(
                    '5',
                        () => keypadInput('5'),
                  ),

                  keyButton(
                    '6',
                        () => keypadInput('6'),
                  ),

                  keyButton(
                    'CLR',
                    clearInput,
                    fontSize: 14,
                  ),

                  keyButton(
                    '1',
                        () => keypadInput('1'),
                  ),

                  keyButton(
                    '2',
                        () => keypadInput('2'),
                  ),

                  keyButton(
                    '3',
                        () => keypadInput('3'),
                  ),

                  keyButton(
                    'DEL',
                    deleteLastData,
                    fontSize: 14,
                  ),
                  keyButton(
                    '0',
                        () => keypadInput('0'),
                  ),

                  keyButton(
                    '±',
                    toggleSign,
                  ),

                  keyButton(
                    '.',
                        () => keypadInput('.'),
                  ),

                  keyButton(
                    'ENT',
                    enterData,
                    fontSize: 14,
                  ),
                ],
              ),
          ],
        ),
          ),
      ),
    );
  }
}