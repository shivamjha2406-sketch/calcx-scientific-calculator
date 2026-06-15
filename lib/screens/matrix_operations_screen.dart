import 'package:flutter/material.dart';

class MatrixOperationsScreen extends StatelessWidget {

  final List<List<double>> matrix;

  const MatrixOperationsScreen({
    super.key,
    required this.matrix,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),

      appBar: AppBar(
        title: const Text('Matrix Operations'),
        backgroundColor: const Color(0xFF1A1A2E),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const SizedBox(height: 20),

            const Text(
              'Matrix',
              style: TextStyle(
                color: Colors.orange,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView(
                children: matrix.map((row) {

                  return Row(
                    mainAxisAlignment:
                    MainAxisAlignment.center,

                    children: row.map((value) {

                      return Container(
                        width: 60,
                        height: 50,
                        margin: const EdgeInsets.all(4),

                        alignment: Alignment.center,

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                          BorderRadius.circular(8),
                        ),

                        child: Text(
                          value.toString(),
                          style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      );

                    }).toList(),
                  );

                }).toList(),
              ),
            ),

            ElevatedButton(
              onPressed: () {},
              child: const Text('DET(A)'),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {},
              child: const Text('TRANSPOSE'),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {},
              child: const Text('INVERSE'),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}