import 'package:flutter/material.dart';

class EquationDialog extends StatelessWidget {

  final Function(int)
  onEquationSelected;

  const EquationDialog({
    super.key,
    required this.onEquationSelected,
  });

  @override
  Widget build(BuildContext context) {

    return Dialog(

      backgroundColor:
      const Color(0xFF1F1F1F),

      child: Column(

        mainAxisSize:
        MainAxisSize.min,

        children: [

          const Padding(

            padding: EdgeInsets.all(12),

            child: Text(

              'EQN',

              style: TextStyle(
                color: Colors.orange,
                fontSize: 24,
                fontWeight:
                FontWeight.bold,
              ),
            ),
          ),

          ListTile(
            title: const Text(
              '1 : aX + bY = c',
              style: TextStyle(
                color: Colors.white,
              ),
            ),

            onTap: () {
              Navigator.pop(context);
              onEquationSelected(1);
            },
          ),

          ListTile(
            title: const Text(
              '2 : aX + bY + cZ = d',
              style: TextStyle(
                color: Colors.white,
              ),
            ),

            onTap: () {
              onEquationSelected(2);
              Navigator.pop(context);
            },
          ),

          ListTile(
            title: const Text(
              '3 : aX² + bX + c = 0',
              style: TextStyle(
                color: Colors.white,
              ),
            ),

            onTap: () {
              onEquationSelected(3);
              Navigator.pop(context);
            },
          ),

          ListTile(
            title: const Text(
              '4 : aX³ + bX² + cX + d = 0',
              style: TextStyle(
                color: Colors.white,
              ),
            ),

            onTap: () {
              onEquationSelected(4);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}