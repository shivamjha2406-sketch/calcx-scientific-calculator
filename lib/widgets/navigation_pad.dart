import 'package:flutter/material.dart';

class NavigationPad extends StatelessWidget {

  final VoidCallback onUp;
  final VoidCallback onDown;
  final VoidCallback onLeft;
  final VoidCallback onRight;

  const NavigationPad({
    super.key,
    required this.onUp,
    required this.onDown,
    required this.onLeft,
    required this.onRight,
  });

  Widget arrowButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {

    return GestureDetector(

      onTap: onTap,

      child: Container(

        width: 42,
        height: 42,

        decoration: BoxDecoration(

          color: const Color(0xFF5A5A5A),

          borderRadius:
          BorderRadius.circular(12),
        ),

        child: Icon(
          icon,
          color: Colors.white,
          size: 20,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return SizedBox(

      width: 150,
      height: 150,

      child: Stack(

        children: [

          Align(
            alignment: Alignment.topCenter,
            child: arrowButton(
              icon: Icons.keyboard_arrow_up,
              onTap: onUp,
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: arrowButton(
              icon: Icons.keyboard_arrow_down,
              onTap: onDown,
            ),
          ),

          Align(
            alignment: Alignment.centerLeft,
            child: arrowButton(
              icon: Icons.keyboard_arrow_left,
              onTap: onLeft,
            ),
          ),

          Align(
            alignment: Alignment.centerRight,
            child: arrowButton(
              icon: Icons.keyboard_arrow_right,
              onTap: onRight,
            ),
          ),

          Center(
            child: Container(

              width: 38,
              height: 38,

              decoration: const BoxDecoration(
                color: Color(0xFF3A3A3A),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}