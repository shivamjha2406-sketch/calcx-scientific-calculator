import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
class TableScreen extends StatefulWidget {
  const TableScreen({super.key});

  @override
  State<TableScreen> createState() =>
      _TableScreenState();
}

class _TableScreenState
    extends State<TableScreen> {

  final TextEditingController fController =
  TextEditingController();

  final TextEditingController gController =
  TextEditingController();

  final TextEditingController startController =
  TextEditingController();

  final TextEditingController endController =
  TextEditingController();

  final TextEditingController stepController =
  TextEditingController();

  String activeField = 'f';

  bool showKeyboard = true;

  List<List<num>> tableData = [];

  void insertText(String value) {

    setState(() {

      TextEditingController controller;

      switch (activeField) {

        case 'start':
          controller = startController;
          break;

        case 'end':
          controller = endController;
          break;

        case 'step':
          controller = stepController;
          break;

        case 'g':
          controller = gController;
          break;

        default:
          controller = fController;
      }

      controller.text += value;
    });
  }

  void backspace() {

    setState(() {

      TextEditingController controller;

      switch (activeField) {

        case 'start':
          controller = startController;
          break;

        case 'end':
          controller = endController;
          break;

        case 'step':
          controller = stepController;
          break;

        case 'g':
          controller = gController;
          break;

        default:
          controller = fController;
      }

      if (controller.text.isNotEmpty) {

        controller.text = controller.text.substring(
          0,
          controller.text.length - 1,
        );
      }
    });
  }

  Widget buildKeypad() {

    final buttons = [

      '7','8','9','+',
      '4','5','6','-',
      '1','2','3','×',
      '0','.','^','÷',

      'x','x²','xⁿ','π',
      '(' , ')' , '⌫' , 'CLR',

      'sin(','cos(','tan(','log(',
      'ln(',
    ];

    return GridView.builder(

      itemCount: buttons.length,

      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(

        crossAxisCount: 4,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 2,
      ),

      itemBuilder: (_, index) {

        String text =
        buttons[index];

        return ElevatedButton(

          onPressed: () {

            if (text == '⌫') {
              backspace();
              return;
            }

            if (text == 'CLR') {

              TextEditingController controller;

              switch (activeField) {

                case 'start':
                  controller = startController;
                  break;

                case 'end':
                  controller = endController;
                  break;

                case 'step':
                  controller = stepController;
                  break;

                case 'g':
                  controller = gController;
                  break;

                default:
                  controller = fController;
              }

              controller.clear();

              setState(() {});

              return;
            }

            if (text == 'x²') {
              insertText('x^2');
              return;
            }

            if (text == 'xⁿ') {
              insertText('x^');
              return;
            }

            if (text == 'π') {
              insertText('π');
              return;
            }

            insertText(text);
          },

          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              text,
              maxLines: 1,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      },
    );
  }

  void generateTable() {

    try {

      double start =
          double.tryParse(
            startController.text,
          ) ?? 0;

      double end =
          double.tryParse(
            endController.text,
          ) ?? 0;

      double step =
          double.tryParse(
            stepController.text,
          ) ?? 1;

      if (step <= 0) {
        throw Exception(
          'Step must be greater than 0',
        );
      }

      if (end < start) {
        throw Exception(
          'End must be >= Start',
        );
      }

      String fExpression =
      fController.text.trim();

      String gExpression =
      gController.text.trim();

      if (fExpression.isEmpty) {
        throw Exception(
          'Enter f(x)',
        );
      }

      fExpression = fExpression
          .toLowerCase()
          .replaceAll('π', '${3.141592653589793}')
          .replaceAll('x²', 'x^2')
          .replaceAll('×', '*')
          .replaceAll('÷', '/');

      gExpression = gExpression
          .toLowerCase()
          .replaceAll('π', '${3.141592653589793}')
          .replaceAll('x²', 'x^2')
          .replaceAll('×', '*')
          .replaceAll('÷', '/');

      fExpression = fExpression.replaceAllMapped(
        RegExp(r'(\d)x'),
            (m) => '${m.group(1)}*x',
      );

      gExpression = gExpression.replaceAllMapped(
        RegExp(r'(\d)x'),
            (m) => '${m.group(1)}*x',
      );

      Parser parser = Parser();

      Expression fExp =
      parser.parse(fExpression);

      Expression? gExp;

      if (gExpression.isNotEmpty) {
        gExp = parser.parse(gExpression);
      }

      tableData.clear();

      for (
      double x = start;
      x <= end;
      x += step
      ) {

        ContextModel cm =
        ContextModel();

        cm.bindVariable(
          Variable('x'),
          Number(x),
        );

        double fValue =
        fExp.evaluate(
          EvaluationType.REAL,
          cm,
        );

        if (gExp != null) {

          double gValue =
          gExp.evaluate(
            EvaluationType.REAL,
            cm,
          );

          tableData.add([
            x,
            fValue,
            gValue,
          ]);

        } else {

          tableData.add([
            x,
            fValue,
          ]);
        }
      }

      setState(() {

        showKeyboard = false;
      });

    } catch (e) {

      showDialog(
        context: context,
        builder: (_) =>
            AlertDialog(
              title: const Text(
                'Error',
              ),
              content: Text(
                e.toString(),
              ),
            ),
      );
    }
  }

  String formatNumber(num value) {

    if (value % 1 == 0) {
      return value
          .toInt()
          .toString();
    }

    return value
        .toStringAsFixed(6)
        .replaceAll(
      RegExp(r'0+$'),
      '',
    )
        .replaceAll(
      RegExp(r'\.$'),
      '',
    );
  }

  Widget buildTable() {

    bool hasG =
        tableData.isNotEmpty &&
            tableData.first.length == 3;

    return Column(

      children: [

        ElevatedButton(

          onPressed: () {

            setState(() {

              showKeyboard = true;
            });
          },

          child: const Text(
            'EDIT',
          ),
        ),

        const SizedBox(
          height: 10,
        ),

        Expanded(

          child: SingleChildScrollView(

            scrollDirection:
            Axis.horizontal,

            child:
            SingleChildScrollView(
            child: Card(
    elevation: 4,
    child: Padding(
    padding: const EdgeInsets.all(8),

              child: DataTable(

                headingRowColor:
                WidgetStateProperty.all(
                  Colors.black26,
                ),

                columns: [

                  const DataColumn(
                    label: Text(
                      'x',
                    ),
                  ),

                  const DataColumn(
                    label: Text(
                      'f(x)',
                    ),
                  ),

                  if (hasG)

                    const DataColumn(
                      label: Text(
                        'g(x)',
                      ),
                    ),
                ],

                rows: tableData.map(
                      (row) {

                    return DataRow(

                      cells: [

                        DataCell(
                          Text(
                            formatNumber(
                              row[0],
                            ),
                          ),
                        ),

                        DataCell(
                          Text(
                            formatNumber(
                              row[1],
                            ),
                          ),
                        ),

                        if (hasG)

                          DataCell(
                            Text(
                              formatNumber(
                                row[2],
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ).toList(),
              ),
    ),
            ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('TABLE'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            GestureDetector(
              onTap: () {
                setState(() {
                  activeField = 'f';
                });
              },
              child: AbsorbPointer(
                child: TextField(
                  controller: fController,
                  maxLines: 2,
                  decoration: InputDecoration(
                    labelText: 'f(x)',
                    hintText: 'x²+2*x+1',
                    border: const OutlineInputBorder(),
                    suffixIcon: activeField == 'f'
                        ? const Icon(
                      Icons.edit,
                      color: Colors.orange,
                    )
                        : null,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            GestureDetector(
              onTap: () {
                setState(() {
                  activeField = 'g';
                });
              },
              child: AbsorbPointer(
                child: TextField(
                  controller: gController,
                  maxLines: 2,
                  decoration: InputDecoration(
                    labelText: 'g(x) (Optional)',
                    hintText: 'x³',
                    border: const OutlineInputBorder(),
                    suffixIcon: activeField == 'g'
                        ? const Icon(
                      Icons.edit,
                      color: Colors.orange,
                    )
                        : null,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            Row(
              children: [

                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        activeField = 'start';
                      });
                    },
                    child: AbsorbPointer(
                      child: TextField(
                        controller: startController,
                        decoration: InputDecoration(
                          labelText: 'Start',
                          border: const OutlineInputBorder(),
                          suffixIcon: activeField == 'start'
                              ? const Icon(
                            Icons.edit,
                            color: Colors.orange,
                          )
                              : null,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        activeField = 'end';
                      });
                    },
                    child: AbsorbPointer(
                      child: TextField(
                        controller: endController,
                        decoration: InputDecoration(
                          labelText: 'End',
                          border: const OutlineInputBorder(),
                          suffixIcon: activeField == 'end'
                              ? const Icon(
                            Icons.edit,
                            color: Colors.orange,
                          )
                              : null,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            GestureDetector(
              onTap: () {
                setState(() {
                  activeField = 'step';
                });
              },
              child: AbsorbPointer(
                child: TextField(
                  controller: stepController,
                  decoration: InputDecoration(
                    labelText: 'Step',
                    border: const OutlineInputBorder(),
                    suffixIcon: activeField == 'step'
                        ? const Icon(
                      Icons.edit,
                      color: Colors.orange,
                    )
                        : null,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: generateTable,
              child: const Text(
                'GENERATE',
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: showKeyboard
                  ? buildKeypad()
                  : buildTable(),
            ),
          ],
        ),
      ),
    );
  }
}