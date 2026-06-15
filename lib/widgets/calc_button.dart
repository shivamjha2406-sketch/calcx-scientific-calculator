import 'package:flutter/material.dart';

class CalcButton extends StatelessWidget {

  final String text;
  final String? shiftText;
  final String? alphaText;

  final VoidCallback onPressed;

  final Color backgroundColor;
  final double fontSize;

  const CalcButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.shiftText,
    this.alphaText,
    this.backgroundColor =
    const Color(0xFF2B2B2B),
    this.fontSize = 24,
  });

  @override
  Widget build(BuildContext context) {

    return Expanded(
      child: Padding(

        padding: const EdgeInsets.all(3),

        child: SizedBox(

          height: 54,

          child: ElevatedButton(

            onPressed: onPressed,

            style: ElevatedButton.styleFrom(
              backgroundColor:
              backgroundColor,

              padding:
              const EdgeInsets.all(4),

              shape:
              RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(8),
              ),
            ),

            child: Stack(

              children: [

                // SHIFT LABEL
                if (shiftText != null)
                  Positioned(
                    top: 0,
                    left: 0,
                    child: Text(
                      shiftText!,
                      style:
                      const TextStyle(
                        fontSize: 9,
                        color: Colors.yellow,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ),

                // ALPHA LABEL
                if (alphaText != null)
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Text(
                      alphaText!,
                      style:
                      const TextStyle(
                        fontSize: 9,
                        color: Colors.pink,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ),

                // MAIN LABEL
                Center(
                  child: Text(
                    text,

                    style: TextStyle(
                      fontSize: fontSize,
                      color: Colors.white,
                      fontWeight:
                      FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}