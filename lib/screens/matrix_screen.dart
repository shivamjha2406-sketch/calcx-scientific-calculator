import 'package:flutter/material.dart';
import 'matrix_entry_screen.dart';

class MatrixScreen extends StatefulWidget {
  const MatrixScreen({super.key});

  @override
  State<MatrixScreen> createState() =>
      _MatrixScreenState();
}

class _MatrixScreenState
    extends State<MatrixScreen> {

  int rows = 2;
  int cols = 2;

  Widget buildMatrixPreview() {
    return Container(
      width: 260,
      height: 260,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withOpacity(0.5),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: List.generate(
          rows,
              (r) => Expanded(
            child: Row(
              children: List.generate(
                cols,
                    (c) => Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.orange.withValues(
                          alpha: 0.5,
                        ),
                      ),
                    ),
                    child: const Center(
                      child: const Center(
                        child: CircleAvatar(
                          radius: 5,
                          backgroundColor: Colors.orange,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildSelector(
      String label,
      int value,
      VoidCallback minus,
      VoidCallback plus,
      ) {
    return Row(
      mainAxisAlignment:
      MainAxisAlignment.spaceBetween,
      children: [

        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),

        Row(
          children: [

            IconButton(
              onPressed: minus,
              icon: const Icon(
                Icons.arrow_left,
                color: Colors.orange,
                size: 36,
              ),
            ),

            Container(
              width: 60,
              height: 45,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius:
                BorderRadius.circular(10),
              ),
              child: Text(
                '$value',
                style: const TextStyle(
                  color: Colors.orange,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            IconButton(
              onPressed: plus,
              icon: const Icon(
                Icons.arrow_right,
                color: Colors.orange,
                size: 36,
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      const Color(0xFF1A1A2E),

      appBar: AppBar(

        title:
        const Text('Matrix'),

        backgroundColor:
        const Color(0xFF1A1A2E),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF23233B),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: Colors.white24,
                ),
              ),
              child: Column(
                children: [

                  const Text(
                    'MATRIX A',
                    style: TextStyle(
                      color: Colors.orange,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Divider(
                    color: Colors.orange,
                  ),

                  const SizedBox(height: 20),

                  Text(
                    '$rows × $cols',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Preview',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 30),

                  buildMatrixPreview(),

                  const SizedBox(height: 30),

                  buildSelector(
                    'ROWS',
                    rows,
                        () {
                      setState(() {
                        if (rows > 1) rows--;
                      });
                    },
                        () {
                      setState(() {
                        if (rows < 4) rows++;
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  buildSelector(
                    'COLS',
                    cols,
                        () {
                      setState(() {
                        if (cols > 1) cols--;
                      });
                    },
                        () {
                      setState(() {
                        if (cols < 4) cols++;
                      });
                    },
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: () {

                        showDialog(

                          context: context,

                          builder: (dialogContext) {

                            return AlertDialog(

                              backgroundColor:
                              const Color(0xFF1F1F1F),

                              title: const Text(
                                'Select Matrix',
                                style: TextStyle(
                                  color: Colors.orange,
                                ),
                              ),

                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [

                                  ElevatedButton(

                                    onPressed: () {

                                      Navigator.pop(dialogContext);

                                      Navigator.push(

                                        context,

                                        MaterialPageRoute(

                                          builder: (_) =>
                                              MatrixEntryScreen(
                                                rows: rows,
                                                cols: cols,
                                                matrixName: 'A',
                                              ),
                                        ),
                                      );
                                    },

                                    child:
                                    const Text('Matrix A'),
                                  ),

                                  const SizedBox(height: 10),

                                  ElevatedButton(

                                    onPressed: () {

                                      Navigator.pop(dialogContext);

                                      Navigator.push(

                                        context,

                                        MaterialPageRoute(

                                          builder: (_) =>
                                              MatrixEntryScreen(
                                                rows: rows,
                                                cols: cols,
                                                matrixName: 'B',
                                              ),
                                        ),
                                      );
                                    },

                                    child:
                                    const Text('Matrix B'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF9800),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        elevation: 8,
                      ),
                      child: const Text(
                        'CREATE MATRIX',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}