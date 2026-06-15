import 'package:flutter/material.dart';
import '../logic/matrix_memory.dart';
class MatrixEntryScreen extends StatefulWidget {

  final int rows;
  final int cols;
  final String matrixName;

  const MatrixEntryScreen({
    super.key,
    required this.rows,
    required this.cols,
    required this.matrixName,
  });

  @override
  State<MatrixEntryScreen> createState() =>
      _MatrixEntryScreenState();
}

class _MatrixEntryScreenState
    extends State<MatrixEntryScreen> {

  late List<List<TextEditingController>>
  controllers;
  int selectedRow = 0;
  int selectedCol = 0;

  void showMatrixDialog(
      String title,
      List<List<double>> matrix,
      ) {

    showDialog(

      context: context,

      builder: (dialogContext) {

        return Dialog(

          backgroundColor:
          const Color(0xFF1F1F1F),

          child: Padding(

            padding:
            const EdgeInsets.all(20),

            child: Column(

              mainAxisSize:
              MainAxisSize.min,

              children: [

                Text(

                  title,

                  style: const TextStyle(
                    color: Colors.orange,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                ...matrix.map(

                      (row) => Row(

                    mainAxisAlignment:
                    MainAxisAlignment.center,

                    children: row.map(

                          (value) {

                        return Container(

                          width: 90,
                          height: 65,

                          margin:
                          const EdgeInsets.all(4),

                          alignment:
                          Alignment.center,

                          decoration:
                          BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                            BorderRadius.circular(8),
                          ),

                          child: Text(
                            value.toStringAsFixed(2),
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        );
                      },
                    ).toList(),
                  ),
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('OK'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void insertValue(String value) {
    setState(() {
      controllers[selectedRow][selectedCol].text += value;
    });
  }

  void deleteValue() {
    setState(() {
      String text =
          controllers[selectedRow][selectedCol].text;

      if (text.isNotEmpty) {
        controllers[selectedRow][selectedCol].text =
            text.substring(0, text.length - 1);
      }
    });
  }

  void clearValue() {
    setState(() {
      controllers[selectedRow][selectedCol].clear();
    });
  }
  double determinant2x2(List<List<double>> m) {
    return (m[0][0] * m[1][1]) -
        (m[0][1] * m[1][0]);
  }

  double determinant3x3(
      List<List<double>> m) {

    return

      m[0][0] *

          (m[1][1] * m[2][2] -
              m[1][2] * m[2][1])

          -

          m[0][1] *

              (m[1][0] * m[2][2] -
                  m[1][2] * m[2][0])

          +

          m[0][2] *

              (m[1][0] * m[2][1] -
                  m[1][1] * m[2][0]);
  }


  List<List<double>> inverse2x2(
      List<List<double>> m) {

    double det =
    determinant2x2(m);

    if (det == 0) {
      throw Exception(
        'Matrix is singular',
      );
    }

    return [

      [
        m[1][1] / det,
        -m[0][1] / det,
      ],

      [
        -m[1][0] / det,
        m[0][0] / det,
      ],
    ];
  }

  List<List<double>> getMatrix() {

    List<List<double>> matrix = [];

    for (int r = 0; r < widget.rows; r++) {

      List<double> row = [];

      for (int c = 0; c < widget.cols; c++) {

        row.add(
          double.tryParse(
            controllers[r][c].text,
          ) ?? 0,
        );
      }

      matrix.add(row);
    }

    return matrix;
  }

  List<List<double>> transposeMatrix(
      List<List<double>> matrix) {

    int rows = matrix.length;
    int cols = matrix[0].length;

    List<List<double>> transpose =
    List.generate(
      cols,
          (_) => List.filled(rows, 0),
    );

    for (int i = 0; i < rows; i++) {

      for (int j = 0; j < cols; j++) {

        transpose[j][i] =
        matrix[i][j];
      }
    }

    return transpose;
  }

  List<List<double>> addMatrices(
      List<List<double>> a,
      List<List<double>> b,
      ) {

    int rows = a.length;
    int cols = a[0].length;

    List<List<double>> result =
    List.generate(
      rows,
          (_) => List.filled(cols, 0),
    );

    for (int i = 0; i < rows; i++) {

      for (int j = 0; j < cols; j++) {

        result[i][j] =
            a[i][j] + b[i][j];
      }
    }

    return result;
  }

  List<List<double>> subtractMatrices(
      List<List<double>> a,
      List<List<double>> b,
      ) {

    int rows = a.length;
    int cols = a[0].length;

    List<List<double>> result =
    List.generate(
      rows,
          (_) => List.filled(cols, 0),
    );

    for (int i = 0; i < rows; i++) {

      for (int j = 0; j < cols; j++) {

        result[i][j] =
            a[i][j] - b[i][j];
      }
    }

    return result;
  }

  List<List<double>> multiplyMatrices(
      List<List<double>> a,
      List<List<double>> b,
      ) {

    int rows = a.length;
    int cols = b[0].length;
    int inner = b.length;

    List<List<double>> result =
    List.generate(
      rows,
          (_) => List.filled(cols, 0),
    );

    for (int i = 0; i < rows; i++) {

      for (int j = 0; j < cols; j++) {

        for (int k = 0; k < inner; k++) {

          result[i][j] +=
              a[i][k] * b[k][j];
        }
      }
    }

    return result;
  }
  double traceMatrix(
      List<List<double>> matrix,
      ) {

    double trace = 0;

    for (int i = 0;
    i < matrix.length;
    i++) {

      trace += matrix[i][i];
    }

    return trace;
  }

  List<List<double>> scalarMultiply(
      List<List<double>> matrix,
      double scalar,
      ) {

    List<List<double>> result =
    List.generate(
      matrix.length,
          (i) => List.generate(
        matrix[i].length,
            (j) =>
        matrix[i][j] * scalar,
      ),
    );

    return result;
  }

  List<List<double>> scalarDivide(
      List<List<double>> matrix,
      double scalar,
      ) {

    if (scalar == 0) {
      throw Exception('Division by zero');
    }

    return List.generate(
      matrix.length,
          (i) => List.generate(
        matrix[i].length,
            (j) => matrix[i][j] / scalar,
      ),
    );
  }

  List<List<double>> matrixPower(
      List<List<double>> matrix,
      int power,
      ) {

    if (power < 1) {
      throw Exception('Power must be >= 1');
    }

    List<List<double>> result = matrix;

    for (int i = 1; i < power; i++) {

      result = multiplyMatrices(
        result,
        matrix,
      );
    }

    return result;
  }

  int rankMatrix(List<List<double>> matrix) {

    int rows = matrix.length;
    int cols = matrix[0].length;

    if (rows == 2 && cols == 2) {

      double det = determinant2x2(matrix);

      if (det != 0) return 2;

      bool allZero = true;

      for (var row in matrix) {
        for (var value in row) {
          if (value != 0) {
            allZero = false;
          }
        }
      }

      return allZero ? 0 : 1;
    }

    if (rows == 3 && cols == 3) {

      double det = determinant3x3(matrix);

      if (det != 0) return 3;

      bool allZero = true;

      for (var row in matrix) {
        for (var value in row) {
          if (value != 0) {
            allZero = false;
          }
        }
      }

      return allZero ? 0 : 2;
    }

    throw Exception(
      'Only 2×2 and 3×3 supported',
    );
  }

  bool isSymmetric(
      List<List<double>> matrix,
      ) {

    if (matrix.length !=
        matrix[0].length) {

      return false;
    }

    int n = matrix.length;

    for (int i = 0; i < n; i++) {

      for (int j = 0; j < n; j++) {

        if (matrix[i][j] !=
            matrix[j][i]) {

          return false;
        }
      }
    }

    return true;
  }

  @override
  void initState() {
    super.initState();

    controllers = List.generate(
      widget.rows,
          (_) => List.generate(
        widget.cols,
            (_) => TextEditingController(),
      ),
    );
  }

  Widget keypadButton(String value) {

    return SizedBox(

      width: 90,
      height: 60,

      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor:
          const Color(0xFF23233B),
          foregroundColor: Colors.white,
        ),

        onPressed: () {
          insertValue(value);
        },

        child: Text(
          value,
          style: const TextStyle(
            fontSize: 20,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      const Color(0xFF1A1A2E),

      appBar: AppBar(

        title: Text(
          'Mat${widget.matrixName} '
              '(${widget.rows}×${widget.cols})',
        ),

        backgroundColor:
        const Color(0xFF1A1A2E),
      ),

      body: Padding(

        padding:
        const EdgeInsets.all(16),

        child: Column(

          children: [

            Flexible(

              child: ListView.builder(

                itemCount:
                widget.rows,

                itemBuilder:
                    (context,row){

                  return Row(

                    mainAxisAlignment:
                    MainAxisAlignment.center,

                    children: List.generate(

                      widget.cols,

                          (col){

                        return Container(

                          width: 75,
                          height:65,
                          margin:
                          const EdgeInsets.all(5),

                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedRow = row;
                                selectedCol = col;
                              });
                            },

                            child: Container(
                              alignment: Alignment.center,

                              decoration: BoxDecoration(
                                color: Colors.white,

                                border: Border.all(
                                  color: selectedRow == row &&
                                      selectedCol == col
                                      ? Colors.orange
                                      : Colors.white,
                                  width: 2,
                                ),

                                borderRadius:
                                BorderRadius.circular(6),
                              ),

                              child: Text(
                                controllers[row][col].text,
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),

            Column(
              children: [

                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 20),
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF23233B),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: RichText(
                      text: TextSpan(
                        children: [
                          const TextSpan(
                            text: 'Matrix Size: ',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 20,
                            ),
                          ),
                          TextSpan(
                            text:
                            '${widget.rows} × ${widget.cols}',
                            style: const TextStyle(
                              color: Colors.orange,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                Text(
                  'Selected Cell: A[${selectedRow + 1}, ${selectedCol + 1}]',
                  style: const TextStyle(
                    color: Colors.orange,
                    fontWeight: FontWeight.bold,
                  ),
                ),


                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,
                  children: [
                    keypadButton('7'),
                    keypadButton('8'),
                    keypadButton('9'),
                  ],
                ),

                const SizedBox(height: 8),

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,
                  children: [
                    keypadButton('4'),
                    keypadButton('5'),
                    keypadButton('6'),
                  ],
                ),

                const SizedBox(height: 8),

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,
                  children: [
                    keypadButton('1'),
                    keypadButton('2'),
                    keypadButton('3'),
                  ],
                ),

                const SizedBox(height: 8),

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,
                  children: [
                    keypadButton('0'),
                    keypadButton('.'),
                    keypadButton('-'),
                  ],
                ),

                const SizedBox(height: 8),

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,
                  children: [

                    ElevatedButton(
                      onPressed: deleteValue,
                      child: const Text('DEL'),
                    ),

                    ElevatedButton(
                      onPressed: clearValue,
                      child: const Text('CLR'),
                    ),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        List<List<double>> matrix =
                        getMatrix();

                        if (widget.matrixName == 'A') {

                          MatrixMemory.matrixA = matrix;

                        } else {

                          MatrixMemory.matrixB = matrix;
                        }

                        print('A = ${MatrixMemory.matrixA}');
                        print('B = ${MatrixMemory.matrixB}');

                        showDialog(

                          context: context,

                          builder: (context) {

                            return AlertDialog(

                              backgroundColor: const Color(0xFF1F1F1F),

                              title: const Text(
                                'Matrix Operations',
                                style: TextStyle(
                                  color: Colors.orange,
                                ),
                              ),

                                content: SingleChildScrollView(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                  const Text(
                                    'MEMORY',
                                    style: TextStyle(
                                      color: Colors.orange,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  ElevatedButton(
                                    onPressed: () {

                                      Navigator.pop(context);

                                      if (MatrixMemory.matrixA == null) return;

                                      showMatrixDialog(
                                        'MATRIX A',
                                        MatrixMemory.matrixA!,
                                      );
                                    },
                                    child: const Text('VIEW A'),
                                  ),


                                  ElevatedButton(
                                    onPressed: () {

                                      Navigator.pop(context);

                                      if (MatrixMemory.matrixB == null) return;

                                      showMatrixDialog(
                                        'MATRIX B',
                                        MatrixMemory.matrixB!,
                                      );
                                    },
                                    child: const Text('VIEW B'),
                                  ),

                                  const Divider(),

                                  const Text(
                                    'ARITHMETIC',
                                    style: TextStyle(
                                      color: Colors.orange,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  ElevatedButton(

                                    onPressed: () {

                                      Navigator.pop(context);

                                      if (MatrixMemory.matrixA == null ||
                                          MatrixMemory.matrixB == null) {

                                        showDialog(
                                          context: this.context,
                                          builder: (_) => const AlertDialog(
                                            title: Text('Error'),
                                            content: Text(
                                              'Create Matrix A and Matrix B first',
                                            ),
                                          ),
                                        );

                                        return;
                                      }

                                      List<List<double>> result =
                                      addMatrices(
                                        MatrixMemory.matrixA!,
                                        MatrixMemory.matrixB!,
                                      );


                                      showDialog(

                                        context: this.context,

                                        builder: (dialogContext) {

                                          return Dialog(

                                            backgroundColor:
                                            const Color(0xFF1F1F1F),

                                            child: Padding(

                                              padding:
                                              const EdgeInsets.all(20),

                                              child: Column(

                                                mainAxisSize:
                                                MainAxisSize.min,

                                                children: [

                                                  const Text(
                                                    'A + B',
                                                    style: TextStyle(
                                                      color: Colors.orange,
                                                      fontSize: 20,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),

                                                  const SizedBox(height: 15),

                                                  ...result.map(

                                                        (row) => Row(

                                                      mainAxisAlignment:
                                                      MainAxisAlignment.center,

                                                      children: row.map(

                                                            (value) {

                                                          return Container(

                                                            width: 70,
                                                            height: 55,

                                                            margin:
                                                            const EdgeInsets.all(4),

                                                            alignment:
                                                            Alignment.center,

                                                            decoration:
                                                            BoxDecoration(
                                                              color: Colors.white,
                                                              borderRadius:
                                                              BorderRadius.circular(8),
                                                            ),

                                                            child: Text(

                                                              value
                                                                  .toStringAsFixed(0),

                                                              style:
                                                              const TextStyle(
                                                                color: Colors.black,
                                                                fontWeight:
                                                                FontWeight.bold,
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      ).toList(),
                                                    ),
                                                  ),

                                                  const SizedBox(height: 15),

                                                  ElevatedButton(
                                                    onPressed: () {
                                                      Navigator.pop(
                                                          dialogContext);
                                                    },
                                                    child:
                                                    const Text('OK'),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },

                                    child: const Text('A + B'),
                                  ),

                                  ElevatedButton(

                                    onPressed: () {

                                      Navigator.pop(context);

                                      if (MatrixMemory.matrixA == null ||
                                          MatrixMemory.matrixB == null) {

                                        showDialog(
                                          context: this.context,
                                          builder: (_) => const AlertDialog(
                                            title: Text('Error'),
                                            content: Text(
                                              'Create Matrix A and Matrix B first',
                                            ),
                                          ),
                                        );

                                        return;
                                      }

                                      List<List<double>> result =
                                      subtractMatrices(
                                        MatrixMemory.matrixA!,
                                        MatrixMemory.matrixB!,
                                      );

                                      showDialog(

                                        context: this.context,

                                        builder: (dialogContext) {

                                          return Dialog(

                                            backgroundColor:
                                            const Color(0xFF1F1F1F),

                                            child: Padding(

                                              padding:
                                              const EdgeInsets.all(20),

                                              child: Column(

                                                mainAxisSize:
                                                MainAxisSize.min,

                                                children: [

                                                  const Text(
                                                    'A - B',
                                                    style: TextStyle(
                                                      color: Colors.orange,
                                                      fontSize: 20,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),

                                                  const SizedBox(height: 15),

                                                  ...result.map(

                                                        (row) => Row(

                                                      mainAxisAlignment:
                                                      MainAxisAlignment.center,

                                                      children: row.map(

                                                            (value) {

                                                          return Container(

                                                            width: 70,
                                                            height: 55,

                                                            margin:
                                                            const EdgeInsets.all(4),

                                                            alignment:
                                                            Alignment.center,

                                                            decoration:
                                                            BoxDecoration(
                                                              color: Colors.white,
                                                              borderRadius:
                                                              BorderRadius.circular(8),
                                                            ),

                                                            child: Text(

                                                              value
                                                                  .toStringAsFixed(0),

                                                              style:
                                                              const TextStyle(
                                                                color: Colors.black,
                                                                fontWeight:
                                                                FontWeight.bold,
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      ).toList(),
                                                    ),
                                                  ),

                                                  const SizedBox(height: 15),

                                                  ElevatedButton(
                                                    onPressed: () {
                                                      Navigator.pop(
                                                          dialogContext);
                                                    },
                                                    child:
                                                    const Text('OK'),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },

                                    child: const Text('A - B'),
                                  ),

                                  ElevatedButton(

                                    onPressed: () {

                                      Navigator.pop(context);

                                      if (MatrixMemory.matrixA == null ||
                                          MatrixMemory.matrixB == null) {

                                        showDialog(
                                          context: this.context,
                                          builder: (_) => const AlertDialog(
                                            title: Text('Error'),
                                            content: Text(
                                              'Create Matrix A and Matrix B first',
                                            ),
                                          ),
                                        );

                                        return;
                                      }
                                      if (MatrixMemory.matrixA![0].length !=
                                          MatrixMemory.matrixB!.length) {

                                        showDialog(
                                          context: this.context,
                                          builder: (_) => const AlertDialog(
                                            title: Text('Error'),
                                            content: Text(
                                              'Matrix dimensions do not match for multiplication',
                                            ),
                                          ),
                                        );

                                        return;
                                      }

                                      List<List<double>> result =
                                      multiplyMatrices(
                                        MatrixMemory.matrixA!,
                                        MatrixMemory.matrixB!,
                                      );

                                      showDialog(

                                        context: this.context,

                                        builder: (dialogContext) {

                                          return Dialog(

                                            backgroundColor:
                                            const Color(0xFF1F1F1F),

                                            child: Padding(

                                              padding:
                                              const EdgeInsets.all(20),

                                              child: Column(

                                                mainAxisSize:
                                                MainAxisSize.min,

                                                children: [

                                                  const Text(
                                                    'A × B',
                                                    style: TextStyle(
                                                      color: Colors.orange,
                                                      fontSize: 20,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),

                                                  const SizedBox(height: 15),

                                                  ...result.map(

                                                        (row) => Row(

                                                      mainAxisAlignment:
                                                      MainAxisAlignment.center,

                                                      children: row.map(

                                                            (value) {

                                                          return Container(

                                                            width: 70,
                                                            height: 55,

                                                            margin:
                                                            const EdgeInsets.all(4),

                                                            alignment:
                                                            Alignment.center,

                                                            decoration:
                                                            BoxDecoration(
                                                              color: Colors.white,
                                                              borderRadius:
                                                              BorderRadius.circular(8),
                                                            ),

                                                            child: Text(

                                                              value.toStringAsFixed(0),

                                                              style:
                                                              const TextStyle(
                                                                color: Colors.black,
                                                                fontWeight:
                                                                FontWeight.bold,
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      ).toList(),
                                                    ),
                                                  ),

                                                  const SizedBox(height: 15),

                                                  ElevatedButton(
                                                    onPressed: () {
                                                      Navigator.pop(dialogContext);
                                                    },
                                                    child: const Text('OK'),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },

                                    child: const Text('A × B'),
                                  ),

                                  ElevatedButton(

                                    onPressed: () {

                                      Navigator.pop(context);

                                      if (MatrixMemory.matrixA == null) {

                                        showDialog(
                                          context: this.context,
                                          builder: (_) => const AlertDialog(
                                            title: Text('Error'),
                                            content: Text('Matrix A not found'),
                                          ),
                                        );

                                        return;
                                      }

                                      TextEditingController scalarController =
                                      TextEditingController();

                                      showDialog(

                                        context: this.context,

                                        builder: (dialogContext) {

                                          return AlertDialog(

                                            backgroundColor:
                                            const Color(0xFF1F1F1F),

                                            title: const Text(
                                              'A × k',
                                              style: TextStyle(
                                                color: Colors.orange,
                                              ),
                                            ),

                                            content: TextField(
                                              controller: scalarController,
                                              keyboardType:
                                              TextInputType.number,
                                              style: const TextStyle(
                                                color: Colors.white,
                                              ),
                                              decoration:
                                              const InputDecoration(
                                                hintText: 'Enter k',
                                              ),
                                            ),

                                            actions: [

                                              ElevatedButton(

                                                onPressed: () {

                                                  double scalar =
                                                      double.tryParse(
                                                          scalarController.text)
                                                          ?? 0;

                                                  List<List<double>> result =
                                                  scalarMultiply(
                                                    MatrixMemory.matrixA!,
                                                    scalar,
                                                  );

                                                  Navigator.pop(dialogContext);

                                                  showDialog(

                                                    context: this.context,

                                                    builder: (resultContext) {

                                                      return Dialog(

                                                        backgroundColor:
                                                        const Color(0xFF1F1F1F),

                                                        child: Padding(

                                                          padding:
                                                          const EdgeInsets.all(20),

                                                          child: Column(

                                                            mainAxisSize:
                                                            MainAxisSize.min,

                                                            children: [

                                                              Text(
                                                                'A × $scalar',
                                                                style:
                                                                const TextStyle(
                                                                  color:
                                                                  Colors.orange,
                                                                  fontSize: 20,
                                                                  fontWeight:
                                                                  FontWeight.bold,
                                                                ),
                                                              ),

                                                              const SizedBox(
                                                                  height: 15),

                                                              ...result.map(

                                                                    (row) => Row(

                                                                  mainAxisAlignment:
                                                                  MainAxisAlignment.center,

                                                                  children: row.map(

                                                                        (value) {

                                                                      return Container(

                                                                        width: 70,
                                                                        height: 55,

                                                                        margin:
                                                                        const EdgeInsets.all(4),

                                                                        alignment:
                                                                        Alignment.center,

                                                                        decoration:
                                                                        BoxDecoration(
                                                                          color:
                                                                          Colors.white,
                                                                          borderRadius:
                                                                          BorderRadius.circular(8),
                                                                        ),

                                                                        child: Text(

                                                                          value
                                                                              .toStringAsFixed(2),

                                                                          style:
                                                                          const TextStyle(
                                                                            color:
                                                                            Colors.black,
                                                                            fontWeight:
                                                                            FontWeight.bold,
                                                                          ),
                                                                        ),
                                                                      );
                                                                    },
                                                                  ).toList(),
                                                                ),
                                                              ),

                                                              const SizedBox(
                                                                  height: 15),

                                                              ElevatedButton(
                                                                onPressed: () {
                                                                  Navigator.pop(
                                                                      resultContext);
                                                                },
                                                                child:
                                                                const Text('OK'),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                  );
                                                },

                                                child: const Text('CALCULATE'),
                                              ),
                                            ],
                                          );
                                        },
                                      );
                                    },

                                    child: const Text('A × k'),
                                  ),

                                      ElevatedButton(

                                        onPressed: () {

                                          Navigator.pop(context);

                                          if (MatrixMemory.matrixB == null) {

                                            showDialog(
                                              context: this.context,
                                              builder: (_) => const AlertDialog(
                                                title: Text('Error'),
                                                content: Text('Matrix B not found'),
                                              ),
                                            );

                                            return;
                                          }

                                          TextEditingController scalarController =
                                          TextEditingController();

                                          showDialog(

                                            context: this.context,

                                            builder: (dialogContext) {

                                              return AlertDialog(

                                                backgroundColor:
                                                const Color(0xFF1F1F1F),

                                                title: const Text(
                                                  'B × k',
                                                  style: TextStyle(
                                                    color: Colors.orange,
                                                  ),
                                                ),

                                                content: TextField(
                                                  controller: scalarController,
                                                  keyboardType:
                                                  TextInputType.number,
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                  decoration:
                                                  const InputDecoration(
                                                    hintText: 'Enter k',
                                                  ),
                                                ),

                                                actions: [

                                                  ElevatedButton(

                                                    onPressed: () {

                                                      double scalar =
                                                          double.tryParse(
                                                              scalarController.text)
                                                              ?? 0;

                                                      List<List<double>> result =
                                                      scalarMultiply(
                                                        MatrixMemory.matrixB!,
                                                        scalar,
                                                      );

                                                      Navigator.pop(dialogContext);

                                                      showDialog(

                                                        context: this.context,

                                                        builder: (resultContext) {

                                                          return Dialog(

                                                            backgroundColor:
                                                            const Color(0xFF1F1F1F),

                                                            child: Padding(

                                                              padding:
                                                              const EdgeInsets.all(20),

                                                              child: Column(

                                                                mainAxisSize:
                                                                MainAxisSize.min,

                                                                children: [

                                                                  Text(
                                                                    'B × $scalar',
                                                                    style:
                                                                    const TextStyle(
                                                                      color:
                                                                      Colors.orange,
                                                                      fontSize: 20,
                                                                      fontWeight:
                                                                      FontWeight.bold,
                                                                    ),
                                                                  ),

                                                                  const SizedBox(
                                                                      height: 15),

                                                                  ...result.map(

                                                                        (row) => Row(

                                                                      mainAxisAlignment:
                                                                      MainAxisAlignment.center,

                                                                      children: row.map(

                                                                            (value) {

                                                                          return Container(

                                                                            width: 70,
                                                                            height: 55,

                                                                            margin:
                                                                            const EdgeInsets.all(4),

                                                                            alignment:
                                                                            Alignment.center,

                                                                            decoration:
                                                                            BoxDecoration(
                                                                              color:
                                                                              Colors.white,
                                                                              borderRadius:
                                                                              BorderRadius.circular(8),
                                                                            ),

                                                                            child: Text(

                                                                              value
                                                                                  .toStringAsFixed(2),

                                                                              style:
                                                                              const TextStyle(
                                                                                color:
                                                                                Colors.black,
                                                                                fontWeight:
                                                                                FontWeight.bold,
                                                                              ),
                                                                            ),
                                                                          );
                                                                        },
                                                                      ).toList(),
                                                                    ),
                                                                  ),

                                                                  const SizedBox(
                                                                      height: 15),

                                                                  ElevatedButton(
                                                                    onPressed: () {
                                                                      Navigator.pop(
                                                                          resultContext);
                                                                    },
                                                                    child:
                                                                    const Text('OK'),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      );
                                                    },

                                                    child: const Text('CALCULATE'),
                                                  ),
                                                ],
                                              );
                                            },
                                          );
                                        },

                                        child: const Text('B × k'),
                                      ),

                                      ElevatedButton(

                                        onPressed: () {

                                          Navigator.pop(context);

                                          if (MatrixMemory.matrixA == null) {

                                            showDialog(
                                              context: this.context,
                                              builder: (_) => const AlertDialog(
                                                title: Text('Error'),
                                                content: Text('Matrix A not found'),
                                              ),
                                            );

                                            return;
                                          }

                                          TextEditingController scalarController =
                                          TextEditingController();

                                          showDialog(

                                            context: this.context,

                                            builder: (dialogContext) {

                                              return AlertDialog(

                                                backgroundColor:
                                                const Color(0xFF1F1F1F),

                                                title: const Text(
                                                  'A ÷ k',
                                                  style: TextStyle(
                                                    color: Colors.orange,
                                                  ),
                                                ),

                                                content: TextField(
                                                  controller: scalarController,
                                                  keyboardType:
                                                  TextInputType.number,
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                  decoration:
                                                  const InputDecoration(
                                                    hintText: 'Enter k',
                                                  ),
                                                ),

                                                actions: [

                                                  ElevatedButton(

                                                    onPressed: () {

                                                      double scalar =
                                                          double.tryParse(
                                                              scalarController.text)
                                                              ?? 0;

                                                      List<List<double>> result =
                                                      scalarDivide(
                                                        MatrixMemory.matrixA!,
                                                        scalar,
                                                      );

                                                      Navigator.pop(dialogContext);

                                                      showDialog(

                                                        context: this.context,

                                                        builder: (resultContext) {

                                                          return Dialog(

                                                            backgroundColor:
                                                            const Color(0xFF1F1F1F),

                                                            child: Padding(

                                                              padding:
                                                              const EdgeInsets.all(20),

                                                              child: Column(

                                                                mainAxisSize:
                                                                MainAxisSize.min,

                                                                children: [

                                                                  Text(
                                                                    'A ÷ $scalar',
                                                                    style:
                                                                    const TextStyle(
                                                                      color:
                                                                      Colors.orange,
                                                                      fontSize: 20,
                                                                      fontWeight:
                                                                      FontWeight.bold,
                                                                    ),
                                                                  ),

                                                                  const SizedBox(
                                                                      height: 15),

                                                                  ...result.map(

                                                                        (row) => Row(

                                                                      mainAxisAlignment:
                                                                      MainAxisAlignment.center,

                                                                      children: row.map(

                                                                            (value) {

                                                                          return Container(

                                                                            width: 70,
                                                                            height: 55,

                                                                            margin:
                                                                            const EdgeInsets.all(4),

                                                                            alignment:
                                                                            Alignment.center,

                                                                            decoration:
                                                                            BoxDecoration(
                                                                              color:
                                                                              Colors.white,
                                                                              borderRadius:
                                                                              BorderRadius.circular(8),
                                                                            ),

                                                                            child: Text(

                                                                              value
                                                                                  .toStringAsFixed(2),

                                                                              style:
                                                                              const TextStyle(
                                                                                color:
                                                                                Colors.black,
                                                                                fontWeight:
                                                                                FontWeight.bold,
                                                                              ),
                                                                            ),
                                                                          );
                                                                        },
                                                                      ).toList(),
                                                                    ),
                                                                  ),

                                                                  const SizedBox(
                                                                      height: 15),

                                                                  ElevatedButton(
                                                                    onPressed: () {
                                                                      Navigator.pop(
                                                                          resultContext);
                                                                    },
                                                                    child:
                                                                    const Text('OK'),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      );
                                                    },

                                                    child: const Text('CALCULATE'),
                                                  ),
                                                ],
                                              );
                                            },
                                          );
                                        },

                                        child: const Text('A ÷ k'),
                                      ),

                                      ElevatedButton(

                                        onPressed: () {

                                          Navigator.pop(context);

                                          if (MatrixMemory.matrixB == null) {

                                            showDialog(
                                              context: this.context,
                                              builder: (_) => const AlertDialog(
                                                title: Text('Error'),
                                                content: Text('Matrix B not found'),
                                              ),
                                            );

                                            return;
                                          }

                                          TextEditingController scalarController =
                                          TextEditingController();

                                          showDialog(

                                            context: this.context,

                                            builder: (dialogContext) {

                                              return AlertDialog(

                                                backgroundColor:
                                                const Color(0xFF1F1F1F),

                                                title: const Text(
                                                  'B ÷ k',
                                                  style: TextStyle(
                                                    color: Colors.orange,
                                                  ),
                                                ),

                                                content: TextField(
                                                  controller: scalarController,
                                                  keyboardType:
                                                  TextInputType.number,
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                  decoration:
                                                  const InputDecoration(
                                                    hintText: 'Enter k',
                                                  ),
                                                ),

                                                actions: [

                                                  ElevatedButton(

                                                    onPressed: () {

                                                      double scalar =
                                                          double.tryParse(
                                                              scalarController.text)
                                                              ?? 0;

                                                      List<List<double>> result =
                                                      scalarDivide(
                                                        MatrixMemory.matrixB!,
                                                        scalar,
                                                      );

                                                      Navigator.pop(dialogContext);

                                                      showDialog(

                                                        context: this.context,

                                                        builder: (resultContext) {

                                                          return Dialog(

                                                            backgroundColor:
                                                            const Color(0xFF1F1F1F),

                                                            child: Padding(

                                                              padding:
                                                              const EdgeInsets.all(20),

                                                              child: Column(

                                                                mainAxisSize:
                                                                MainAxisSize.min,

                                                                children: [

                                                                  Text(
                                                                    'B ÷ $scalar',
                                                                    style:
                                                                    const TextStyle(
                                                                      color:
                                                                      Colors.orange,
                                                                      fontSize: 20,
                                                                      fontWeight:
                                                                      FontWeight.bold,
                                                                    ),
                                                                  ),

                                                                  const SizedBox(
                                                                      height: 15),

                                                                  ...result.map(

                                                                        (row) => Row(

                                                                      mainAxisAlignment:
                                                                      MainAxisAlignment.center,

                                                                      children: row.map(

                                                                            (value) {

                                                                          return Container(

                                                                            width: 70,
                                                                            height: 55,

                                                                            margin:
                                                                            const EdgeInsets.all(4),

                                                                            alignment:
                                                                            Alignment.center,

                                                                            decoration:
                                                                            BoxDecoration(
                                                                              color:
                                                                              Colors.white,
                                                                              borderRadius:
                                                                              BorderRadius.circular(8),
                                                                            ),

                                                                            child: Text(

                                                                              value
                                                                                  .toStringAsFixed(2),

                                                                              style:
                                                                              const TextStyle(
                                                                                color:
                                                                                Colors.black,
                                                                                fontWeight:
                                                                                FontWeight.bold,
                                                                              ),
                                                                            ),
                                                                          );
                                                                        },
                                                                      ).toList(),
                                                                    ),
                                                                  ),

                                                                  const SizedBox(
                                                                      height: 15),

                                                                  ElevatedButton(
                                                                    onPressed: () {
                                                                      Navigator.pop(
                                                                          resultContext);
                                                                    },
                                                                    child:
                                                                    const Text('OK'),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      );
                                                    },

                                                    child: const Text('CALCULATE'),
                                                  ),
                                                ],
                                              );
                                            },
                                          );
                                        },

                                        child: const Text('B ÷ k'),
                                      ),

                                      Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,

                                        children: [

                                          ElevatedButton(

                                            onPressed: () {

                                              Navigator.pop(context);

                                              if (MatrixMemory.matrixA == null) {

                                                showDialog(
                                                  context: this.context,
                                                  builder: (_) => const AlertDialog(
                                                    title: Text('Error'),
                                                    content: Text('Matrix A not found'),
                                                  ),
                                                );

                                                return;
                                              }

                                              TextEditingController powerController =
                                              TextEditingController();

                                              showDialog(

                                                context: this.context,

                                                builder: (dialogContext) {

                                                  return AlertDialog(

                                                    backgroundColor:
                                                    const Color(0xFF1F1F1F),

                                                    title: const Text(
                                                      'Aⁿ',
                                                      style: TextStyle(
                                                        color: Colors.orange,
                                                      ),
                                                    ),

                                                    content: TextField(
                                                      controller: powerController,
                                                      keyboardType:
                                                      TextInputType.number,

                                                      style: const TextStyle(
                                                        color: Colors.white,
                                                      ),

                                                      decoration:
                                                      const InputDecoration(
                                                        hintText: 'Enter power',
                                                      ),
                                                    ),

                                                    actions: [

                                                      ElevatedButton(

                                                        onPressed: () {

                                                          int power =
                                                              int.tryParse(
                                                                  powerController.text)
                                                                  ?? 1;

                                                          List<List<double>> matrix =
                                                          MatrixMemory.matrixA!;

                                                          if (power < 1) {

                                                            showDialog(
                                                              context: this.context,
                                                              builder: (_) => const AlertDialog(
                                                                title: Text('Error'),
                                                                content: Text(
                                                                  'Power must be greater than 0',
                                                                ),
                                                              ),
                                                            );

                                                            return;
                                                          }


                                                          List<List<double>> result =
                                                          matrixPower(
                                                            matrix,
                                                            power,
                                                          );

                                                          Navigator.pop(dialogContext);

                                                          showMatrixDialog(
                                                            'A^$power',
                                                            result,
                                                          );
                                                        },

                                                        child:
                                                        const Text('CALCULATE'),
                                                      ),
                                                    ],
                                                  );
                                                },
                                              );
                                            },

                                            child: const Text(
                                              'Aⁿ',
                                              style: TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),

                                          ElevatedButton(

                                            onPressed: () {

                                              Navigator.pop(context);

                                              if (MatrixMemory.matrixB == null) {

                                                showDialog(
                                                  context: this.context,
                                                  builder: (_) => const AlertDialog(
                                                    title: Text('Error'),
                                                    content: Text('Matrix B not found'),
                                                  ),
                                                );

                                                return;
                                              }

                                              TextEditingController powerController =
                                              TextEditingController();

                                              showDialog(

                                                context: this.context,

                                                builder: (dialogContext) {

                                                  return AlertDialog(

                                                    backgroundColor:
                                                    const Color(0xFF1F1F1F),

                                                    title: const Text(
                                                      'Bⁿ',
                                                      style: TextStyle(
                                                        color: Colors.orange,
                                                      ),
                                                    ),

                                                    content: TextField(
                                                      controller: powerController,
                                                      keyboardType:
                                                      TextInputType.number,

                                                      style: const TextStyle(
                                                        color: Colors.white,
                                                      ),

                                                      decoration:
                                                      const InputDecoration(
                                                        hintText: 'Enter power',
                                                      ),
                                                    ),

                                                    actions: [

                                                      ElevatedButton(

                                                        onPressed: () {

                                                          int power =
                                                              int.tryParse(
                                                                  powerController.text)
                                                                  ?? 1;

                                                          List<List<double>> matrix =
                                                          MatrixMemory.matrixB!;

                                                          if (power < 1) {

                                                            showDialog(
                                                              context: this.context,
                                                              builder: (_) => const AlertDialog(
                                                                title: Text('Error'),
                                                                content: Text(
                                                                  'Power must be greater than 0',
                                                                ),
                                                              ),
                                                            );

                                                            return;
                                                          }


                                                          List<List<double>> result =
                                                          matrixPower(
                                                            matrix,
                                                            power,
                                                          );

                                                          Navigator.pop(dialogContext);

                                                          showMatrixDialog(
                                                            'B^$power',
                                                            result,
                                                          );
                                                        },

                                                        child:
                                                        const Text('CALCULATE'),
                                                      ),
                                                    ],
                                                  );
                                                },
                                              );
                                            },

                                            child: const Text(
                                              'Bⁿ',
                                              style: TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),

                                  const Divider(),

                                  const Text(
                                    'ANALYSIS',
                                    style: TextStyle(
                                      color: Colors.orange,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  ElevatedButton(
                                    onPressed: () {

                                      Navigator.pop(context); // close operations popup

                                      if (MatrixMemory.matrixA == null) {

                                        showDialog(
                                          context: this.context,
                                          builder: (_) => const AlertDialog(
                                            title: Text('Error'),
                                            content: Text('Matrix A not found'),
                                          ),
                                        );

                                        return;
                                      }

                                      List<List<double>> matrix =
                                      MatrixMemory.matrixA!;

                                      double det;

                                      if (matrix.length == 2 &&
                                          matrix[0].length == 2) {

                                        det =
                                            determinant2x2(matrix);

                                      } else if (matrix.length == 3 &&
                                          matrix[0].length == 3) {

                                        det =
                                            determinant3x3(matrix);

                                      } else {

                                        showDialog(
                                          context: this.context,
                                          builder: (_) =>
                                          const AlertDialog(
                                            title: Text('Error'),
                                            content: Text(
                                              'Only 2×2 and 3×3 supported',
                                            ),
                                          ),
                                        );

                                        return;
                                      }

                                      showDialog(
                                          context: this.context,
                                          builder: (dialogContext) => Dialog(
                                          backgroundColor: const Color(0xFF1F1F1F),

                                          child: Container(
                                            padding: const EdgeInsets.all(20),

                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,

                                              children: [

                                                const Text(
                                                  'DETERMINANT',
                                                  style: TextStyle(
                                                    color: Colors.orange,
                                                    fontSize: 22,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),

                                                const SizedBox(height: 15),

                                                Text(
                                                  det.toStringAsFixed(4),
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 30,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),

                                                const SizedBox(height: 15),

                                                ElevatedButton(
                                                  onPressed: () {
                                                    Navigator.pop(dialogContext);
                                                  },
                                                  child: const Text('OK'),
                                                ),
                                              ],
                                            ),
                                          ),
                                        )
                                      );
                                    },

                                    child: const Text('DET(A)'),
                                  ),

                                  ElevatedButton(
                                    onPressed: () {

                                      Navigator.pop(context);

                                      if (MatrixMemory.matrixB == null) {

                                        showDialog(
                                          context: this.context,
                                          builder: (_) => const AlertDialog(
                                            title: Text('Error'),
                                            content: Text('Matrix B not found'),
                                          ),
                                        );

                                        return;
                                      }

                                      List<List<double>> matrix =
                                      MatrixMemory.matrixB!;

                                      double det;

                                      if (matrix.length == 2 &&
                                          matrix[0].length == 2){

                                        det =
                                            determinant2x2(matrix);

                                      } else if (matrix.length == 3 &&
                                          matrix[0].length == 3) {

                                        det =
                                            determinant3x3(matrix);

                                      } else {

                                        showDialog(
                                          context: this.context,
                                          builder: (_) =>
                                          const AlertDialog(
                                            title: Text('Error'),
                                            content: Text(
                                              'Only 2×2 and 3×3 supported',
                                            ),
                                          ),
                                        );

                                        return;
                                      }

                                      showDialog(
                                          context: this.context,
                                          builder: (dialogContext) => Dialog(
                                            backgroundColor: const Color(0xFF1F1F1F),

                                            child: Container(
                                              padding: const EdgeInsets.all(20),

                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,

                                                children: [

                                                  const Text(
                                                    'DETERMINANT',
                                                    style: TextStyle(
                                                      color: Colors.orange,
                                                      fontSize: 20,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),

                                                  const SizedBox(height: 15),

                                                  Text(
                                                    det.toStringAsFixed(4),
                                                    style: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 30,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),

                                                  const SizedBox(height: 15),

                                                  ElevatedButton(
                                                    onPressed: () {
                                                      Navigator.pop(dialogContext);
                                                    },
                                                    child: const Text('OK'),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          )
                                      );
                                    },

                                    child: const Text('DET(B)'),
                                  ),

                                  ElevatedButton(

                                    onPressed: () {

                                      Navigator.pop(context);

                                      if (MatrixMemory.matrixA == null) {

                                        showDialog(
                                          context: this.context,
                                          builder: (_) => const AlertDialog(
                                            title: Text('Error'),
                                            content: Text('Matrix A not found'),
                                          ),
                                        );

                                        return;
                                      }

                                      double trace =
                                      traceMatrix(
                                        MatrixMemory.matrixA!,
                                      );

                                      showDialog(

                                        context: this.context,

                                        builder: (dialogContext) {

                                          return Dialog(

                                            backgroundColor:
                                            const Color(0xFF1F1F1F),

                                            child: Container(

                                              padding:
                                              const EdgeInsets.all(20),

                                              child: Column(

                                                mainAxisSize:
                                                MainAxisSize.min,

                                                children: [

                                                  const Text(

                                                    'TRACE(A)',

                                                    style: TextStyle(
                                                      color: Colors.orange,
                                                      fontSize: 20,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),

                                                  const SizedBox(height: 15),

                                                  Text(

                                                    trace.toStringAsFixed(4),

                                                    style: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 30,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),

                                                  const SizedBox(height: 15),

                                                  ElevatedButton(
                                                    onPressed: () {
                                                      Navigator.pop(
                                                          dialogContext);
                                                    },
                                                    child:
                                                    const Text('OK'),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },

                                    child: const Text('TRACE(A)'),
                                  ),


                                  ElevatedButton(

                                    onPressed: () {

                                      Navigator.pop(context);

                                      if (MatrixMemory.matrixB == null) {

                                        showDialog(
                                          context: this.context,
                                          builder: (_) => const AlertDialog(
                                            title: Text('Error'),
                                            content: Text('Matrix B not found'),
                                          ),
                                        );

                                        return;
                                      }

                                      double trace =
                                      traceMatrix(
                                        MatrixMemory.matrixB!,
                                      );

                                      showDialog(

                                        context: this.context,

                                        builder: (dialogContext) {

                                          return Dialog(

                                            backgroundColor:
                                            const Color(0xFF1F1F1F),

                                            child: Container(

                                              padding:
                                              const EdgeInsets.all(20),

                                              child: Column(

                                                mainAxisSize:
                                                MainAxisSize.min,

                                                children: [

                                                  const Text(

                                                    'TRACE(B)',

                                                    style: TextStyle(
                                                      color: Colors.orange,
                                                      fontSize: 20,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),

                                                  const SizedBox(height: 15),

                                                  Text(

                                                    trace.toStringAsFixed(4),

                                                    style: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 30,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),

                                                  const SizedBox(height: 15),

                                                  ElevatedButton(
                                                    onPressed: () {
                                                      Navigator.pop(
                                                          dialogContext);
                                                    },
                                                    child:
                                                    const Text('OK'),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },

                                    child: const Text('TRACE(B)'),
                                  ),

                                      ElevatedButton(

                                        onPressed: () {

                                          Navigator.pop(context);

                                          if (MatrixMemory.matrixA == null) {

                                            showDialog(
                                              context: this.context,
                                              builder: (_) => const AlertDialog(
                                                title: Text('Error'),
                                                content: Text('Matrix A not found'),
                                              ),
                                            );

                                            return;
                                          }

                                          int rank =
                                          rankMatrix(
                                            MatrixMemory.matrixA!,
                                          );

                                          showDialog(

                                            context: this.context,

                                            builder: (dialogContext) {

                                              return Dialog(

                                                backgroundColor:
                                                const Color(0xFF1F1F1F),

                                                child: Container(

                                                  padding:
                                                  const EdgeInsets.all(20),

                                                  child: Column(

                                                    mainAxisSize:
                                                    MainAxisSize.min,

                                                    children: [

                                                      const Text(
                                                        'RANK(A)',
                                                        style: TextStyle(
                                                          color: Colors.orange,
                                                          fontSize: 22,
                                                          fontWeight: FontWeight.bold,
                                                        ),
                                                      ),

                                                      const SizedBox(height: 15),

                                                      Text(
                                                        rank.toString(),
                                                        style: const TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 35,
                                                          fontWeight: FontWeight.bold,
                                                        ),
                                                      ),

                                                      const SizedBox(height: 15),

                                                      ElevatedButton(
                                                        onPressed: () {
                                                          Navigator.pop(dialogContext);
                                                        },
                                                        child: const Text('OK'),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              );
                                            },
                                          );
                                        },

                                        child: const Text('RANK(A)'),
                                      ),

                                      ElevatedButton(

                                        onPressed: () {

                                          Navigator.pop(context);

                                          if (MatrixMemory.matrixB == null) {

                                            showDialog(
                                              context: this.context,
                                              builder: (_) => const AlertDialog(
                                                title: Text('Error'),
                                                content: Text('Matrix B not found'),
                                              ),
                                            );

                                            return;
                                          }

                                          int rank =
                                          rankMatrix(
                                            MatrixMemory.matrixB!,
                                          );

                                          showDialog(

                                            context: this.context,

                                            builder: (dialogContext) {

                                              return Dialog(

                                                backgroundColor:
                                                const Color(0xFF1F1F1F),

                                                child: Container(

                                                  padding:
                                                  const EdgeInsets.all(20),

                                                  child: Column(

                                                    mainAxisSize:
                                                    MainAxisSize.min,

                                                    children: [

                                                      const Text(
                                                        'RANK(B)',
                                                        style: TextStyle(
                                                          color: Colors.orange,
                                                          fontSize: 22,
                                                          fontWeight: FontWeight.bold,
                                                        ),
                                                      ),

                                                      const SizedBox(height: 15),

                                                      Text(
                                                        rank.toString(),
                                                        style: const TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 35,
                                                          fontWeight: FontWeight.bold,
                                                        ),
                                                      ),

                                                      const SizedBox(height: 15),

                                                      ElevatedButton(
                                                        onPressed: () {
                                                          Navigator.pop(dialogContext);
                                                        },
                                                        child: const Text('OK'),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              );
                                            },
                                          );
                                        },

                                        child: const Text('RANK(B)'),
                                      ),

                                      ElevatedButton(

                                        onPressed: () {

                                          Navigator.pop(context);

                                          if (MatrixMemory.matrixA == null) {

                                            showDialog(
                                              context: this.context,
                                              builder: (_) => const AlertDialog(
                                                title: Text('Error'),
                                                content: Text('Matrix A not found'),
                                              ),
                                            );

                                            return;
                                          }

                                          bool symmetric =
                                          isSymmetric(
                                            MatrixMemory.matrixA!,
                                          );

                                          showDialog(

                                            context: this.context,

                                            builder: (dialogContext) {

                                              return Dialog(

                                                backgroundColor:
                                                const Color(0xFF1F1F1F),

                                                child: Container(

                                                  padding:
                                                  const EdgeInsets.all(20),

                                                  child: Column(

                                                    mainAxisSize:
                                                    MainAxisSize.min,

                                                    children: [

                                                      const Text(
                                                        'SYMMETRIC(A)',
                                                        style: TextStyle(
                                                          color: Colors.orange,
                                                          fontSize: 22,
                                                          fontWeight: FontWeight.bold,
                                                        ),
                                                      ),

                                                      const SizedBox(height: 15),

                                                      Text(

                                                        symmetric
                                                            ? 'YES'
                                                            : 'NO',

                                                        style: TextStyle(
                                                          color: symmetric
                                                              ? Colors.green
                                                              : Colors.red,
                                                          fontSize: 35,
                                                          fontWeight:
                                                          FontWeight.bold,
                                                        ),
                                                      ),

                                                      const SizedBox(height: 15),

                                                      ElevatedButton(
                                                        onPressed: () {
                                                          Navigator.pop(
                                                              dialogContext);
                                                        },
                                                        child:
                                                        const Text('OK'),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              );
                                            },
                                          );
                                        },

                                        child:
                                        const Text('SYMMETRIC(A)'),
                                      ),

                                      ElevatedButton(

                                        onPressed: () {

                                          Navigator.pop(context);

                                          if (MatrixMemory.matrixB == null) {

                                            showDialog(
                                              context: this.context,
                                              builder: (_) => const AlertDialog(
                                                title: Text('Error'),
                                                content: Text('Matrix B not found'),
                                              ),
                                            );

                                            return;
                                          }

                                          bool symmetric =
                                          isSymmetric(
                                            MatrixMemory.matrixB!,
                                          );

                                          showDialog(

                                            context: this.context,

                                            builder: (dialogContext) {

                                              return Dialog(

                                                backgroundColor:
                                                const Color(0xFF1F1F1F),

                                                child: Container(

                                                  padding:
                                                  const EdgeInsets.all(20),

                                                  child: Column(

                                                    mainAxisSize:
                                                    MainAxisSize.min,

                                                    children: [

                                                      const Text(
                                                        'SYMMETRIC(B)',
                                                        style: TextStyle(
                                                          color: Colors.orange,
                                                          fontSize: 22,
                                                          fontWeight: FontWeight.bold,
                                                        ),
                                                      ),

                                                      const SizedBox(height: 15),

                                                      Text(

                                                        symmetric
                                                            ? 'YES'
                                                            : 'NO',

                                                        style: TextStyle(
                                                          color: symmetric
                                                              ? Colors.green
                                                              : Colors.red,
                                                          fontSize: 35,
                                                          fontWeight:
                                                          FontWeight.bold,
                                                        ),
                                                      ),

                                                      const SizedBox(height: 15),

                                                      ElevatedButton(
                                                        onPressed: () {
                                                          Navigator.pop(
                                                              dialogContext);
                                                        },
                                                        child:
                                                        const Text('OK'),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              );
                                            },
                                          );
                                        },

                                        child:
                                        const Text('SYMMETRIC(B)'),
                                      ),

                                  ElevatedButton(

                                    onPressed: () {

                                      Navigator.pop(context);

                                      if (MatrixMemory.matrixA == null) {

                                        showDialog(
                                          context: this.context,
                                          builder: (_) => const AlertDialog(
                                            title: Text('Error'),
                                            content: Text('Matrix A not found'),
                                          ),
                                        );

                                        return;
                                      }

                                      List<List<double>> matrix =
                                      MatrixMemory.matrixA!;

                                      List<List<double>> transpose =
                                      transposeMatrix(matrix);

                                      showDialog(

                                        context: this.context,

                                        builder: (dialogContext) {

                                          return Dialog(

                                            backgroundColor:
                                            const Color(0xFF1F1F1F),

                                            child: Padding(

                                              padding:
                                              const EdgeInsets.all(20),

                                              child: Column(

                                                mainAxisSize:
                                                MainAxisSize.min,

                                                children: [

                                                  const Text(

                                                    'TRANSPOSE(A)',

                                                    style: TextStyle(
                                                      color: Colors.orange,
                                                      fontSize: 20,
                                                      fontWeight:
                                                      FontWeight.bold,
                                                    ),
                                                  ),

                                                  const SizedBox(height: 15),

                                                  ...transpose.map(

                                                        (row) => Row(

                                                      mainAxisAlignment:
                                                      MainAxisAlignment.center,

                                                      children: row.map(

                                                            (value) {

                                                          return Container(

                                                            width: 70,
                                                            height: 55,

                                                            margin:
                                                            const EdgeInsets.all(4),

                                                            alignment:
                                                            Alignment.center,

                                                            decoration:
                                                            BoxDecoration(

                                                              color:
                                                              Colors.white,

                                                              borderRadius:
                                                              BorderRadius.circular(8),
                                                            ),

                                                            child: Text(

                                                              value.toStringAsFixed(0),

                                                              style:
                                                              const TextStyle(
                                                                color:
                                                                Colors.black,
                                                                fontWeight:
                                                                FontWeight.bold,
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      ).toList(),
                                                    ),
                                                  ),

                                                  const SizedBox(height: 15),

                                                  ElevatedButton(

                                                    onPressed: () {

                                                      Navigator.pop(
                                                          dialogContext);
                                                    },

                                                    child:
                                                    const Text('OK'),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },

                                    child:
                                    const Text('TRANSPOSE(A)'),
                                  ),

                                  ElevatedButton(

                                    onPressed: () {

                                      Navigator.pop(context);

                                      if (MatrixMemory.matrixB == null) {

                                        showDialog(
                                          context: this.context,
                                          builder: (_) => const AlertDialog(
                                            title: Text('Error'),
                                            content: Text('Matrix B not found'),
                                          ),
                                        );

                                        return;
                                      }

                                      List<List<double>> matrix =
                                      MatrixMemory.matrixB!;

                                      List<List<double>> transpose =
                                      transposeMatrix(matrix);

                                      showDialog(

                                        context: this.context,

                                        builder: (dialogContext) {

                                          return Dialog(

                                            backgroundColor:
                                            const Color(0xFF1F1F1F),

                                            child: Padding(

                                              padding:
                                              const EdgeInsets.all(20),

                                              child: Column(

                                                mainAxisSize:
                                                MainAxisSize.min,

                                                children: [

                                                  const Text(

                                                    'TRANSPOSE(B)',

                                                    style: TextStyle(
                                                      color: Colors.orange,
                                                      fontSize: 20,
                                                      fontWeight:
                                                      FontWeight.bold,
                                                    ),
                                                  ),

                                                  const SizedBox(height: 15),

                                                  ...transpose.map(

                                                        (row) => Row(

                                                      mainAxisAlignment:
                                                      MainAxisAlignment.center,

                                                      children: row.map(

                                                            (value) {

                                                          return Container(

                                                            width: 70,
                                                            height: 55,

                                                            margin:
                                                            const EdgeInsets.all(4),

                                                            alignment:
                                                            Alignment.center,

                                                            decoration:
                                                            BoxDecoration(

                                                              color:
                                                              Colors.white,

                                                              borderRadius:
                                                              BorderRadius.circular(8),
                                                            ),

                                                            child: Text(

                                                              value.toStringAsFixed(0),

                                                              style:
                                                              const TextStyle(
                                                                color:
                                                                Colors.black,
                                                                fontWeight:
                                                                FontWeight.bold,
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      ).toList(),
                                                    ),
                                                  ),

                                                  const SizedBox(height: 15),

                                                  ElevatedButton(

                                                    onPressed: () {

                                                      Navigator.pop(
                                                          dialogContext);
                                                    },

                                                    child:
                                                    const Text('OK'),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },

                                    child:
                                    const Text('TRANSPOSE(B)'),
                                  ),

                                  ElevatedButton(

                                    onPressed: () {

                                      Navigator.pop(context);

                                      if (MatrixMemory.matrixA == null) {

                                        showDialog(
                                          context: this.context,
                                          builder: (_) => const AlertDialog(
                                            title: Text('Error'),
                                            content: Text('Matrix A not found'),
                                          ),
                                        );

                                        return;
                                      }

                                      List<List<double>> matrix =
                                      MatrixMemory.matrixA!;

                                      if (matrix.length != 2 ||
                                          matrix[0].length != 2) {

                                        showDialog(
                                          context: this.context,
                                          builder: (_) => const AlertDialog(
                                            title: Text('Error'),
                                            content: Text(
                                              'Only 2×2 supported currently',
                                            ),
                                          ),
                                        );

                                        return;
                                      }

                                      try {

                                        List<List<double>> inverse =
                                        inverse2x2(matrix);


                                        showDialog(

                                          context: this.context,

                                          builder: (dialogContext) {

                                            return Dialog(

                                              backgroundColor:
                                              const Color(0xFF1F1F1F),

                                              child: Padding(

                                                padding:
                                                const EdgeInsets.all(20),

                                                child: Column(

                                                  mainAxisSize:
                                                  MainAxisSize.min,

                                                  children: [

                                                    const Text(

                                                      'INVERSE(A)',

                                                      style: TextStyle(
                                                        color: Colors.orange,
                                                        fontSize: 20,
                                                        fontWeight:
                                                        FontWeight.bold,
                                                      ),
                                                    ),

                                                    const SizedBox(height: 15),

                                                    ...inverse.map(

                                                          (row) => Row(

                                                        mainAxisAlignment:
                                                        MainAxisAlignment.center,

                                                        children: row.map(

                                                              (value) {

                                                            return Container(

                                                              width: 75,
                                                              height: 55,

                                                              margin:
                                                              const EdgeInsets.all(4),

                                                              alignment:
                                                              Alignment.center,

                                                              decoration:
                                                              BoxDecoration(

                                                                color:
                                                                Colors.white,

                                                                borderRadius:
                                                                BorderRadius.circular(8),
                                                              ),

                                                              child: Text(

                                                                value.toStringAsFixed(2),

                                                                style:
                                                                const TextStyle(
                                                                  color:
                                                                  Colors.black,
                                                                  fontWeight:
                                                                  FontWeight.bold,
                                                                ),
                                                              ),
                                                            );
                                                          },
                                                        ).toList(),
                                                      ),
                                                    ),

                                                    const SizedBox(height: 15),

                                                    ElevatedButton(

                                                      onPressed: () {

                                                        Navigator.pop(
                                                            dialogContext);
                                                      },

                                                      child:
                                                      const Text('OK'),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          },
                                        );

                                      } catch (e) {

                                        showDialog(
                                          context: this.context,
                                          builder: (_) => const AlertDialog(
                                            title: Text('Error'),
                                            content: Text(
                                              'Matrix has no inverse',
                                            ),
                                          ),
                                        );
                                      }
                                    },

                                    child:
                                    const Text('INVERSE(A)'),
                                  ),

                                  ElevatedButton(

                                    onPressed: () {

                                      Navigator.pop(context);

                                      if (MatrixMemory.matrixB == null) {

                                        showDialog(
                                          context: this.context,
                                          builder: (_) => const AlertDialog(
                                            title: Text('Error'),
                                            content: Text('Matrix B not found'),
                                          ),
                                        );

                                        return;
                                      }

                                      List<List<double>> matrix =
                                      MatrixMemory.matrixB!;

                                      if (matrix.length != 2 ||
                                          matrix[0].length != 2) {

                                        showDialog(
                                          context: this.context,
                                          builder: (_) => const AlertDialog(
                                            title: Text('Error'),
                                            content: Text(
                                              'Only 2×2 supported currently',
                                            ),
                                          ),
                                        );

                                        return;
                                      }

                                      try {

                                        List<List<double>> inverse =
                                        inverse2x2(matrix);


                                        showDialog(

                                          context: this.context,

                                          builder: (dialogContext) {

                                            return Dialog(

                                              backgroundColor:
                                              const Color(0xFF1F1F1F),

                                              child: Padding(

                                                padding:
                                                const EdgeInsets.all(20),

                                                child: Column(

                                                  mainAxisSize:
                                                  MainAxisSize.min,

                                                  children: [

                                                    const Text(

                                                      'INVERSE(B)',

                                                      style: TextStyle(
                                                        color: Colors.orange,
                                                        fontSize: 20,
                                                        fontWeight:
                                                        FontWeight.bold,
                                                      ),
                                                    ),

                                                    const SizedBox(height: 15),

                                                    ...inverse.map(

                                                          (row) => Row(

                                                        mainAxisAlignment:
                                                        MainAxisAlignment.center,

                                                        children: row.map(

                                                              (value) {

                                                            return Container(

                                                              width: 75,
                                                              height: 55,

                                                              margin:
                                                              const EdgeInsets.all(4),

                                                              alignment:
                                                              Alignment.center,

                                                              decoration:
                                                              BoxDecoration(

                                                                color:
                                                                Colors.white,

                                                                borderRadius:
                                                                BorderRadius.circular(8),
                                                              ),

                                                              child: Text(

                                                                value.toStringAsFixed(2),

                                                                style:
                                                                const TextStyle(
                                                                  color:
                                                                  Colors.black,
                                                                  fontWeight:
                                                                  FontWeight.bold,
                                                                ),
                                                              ),
                                                            );
                                                          },
                                                        ).toList(),
                                                      ),
                                                    ),

                                                    const SizedBox(height: 15),

                                                    ElevatedButton(

                                                      onPressed: () {

                                                        Navigator.pop(
                                                            dialogContext);
                                                      },

                                                      child:
                                                      const Text('OK'),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          },
                                        );

                                      } catch (e) {

                                        showDialog(
                                          context: this.context,
                                          builder: (_) => const AlertDialog(
                                            title: Text('Error'),
                                            content: Text(
                                              'Matrix has no inverse',
                                            ),
                                          ),
                                        );
                                      }
                                    },

                                    child:
                                    const Text('INVERSE(B)'),
                                  ),
                                ],
                                  ),
                              ),
                            );
                          },
                        );
                      },
                      child: const Text(
                        'DONE ✓',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}