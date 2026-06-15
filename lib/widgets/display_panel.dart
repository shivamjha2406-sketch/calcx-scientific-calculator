import 'package:flutter/material.dart';

class DisplayPanel extends StatelessWidget {
  final String expression;
  final String result;
  final String angleMode;
  final String currentMode;
  final String? baseMode;
  final bool shiftOn;
  final bool alphaOn;

  const DisplayPanel({
    super.key,
    required this.currentMode,
    required this.expression,
    required this.result,
    required this.angleMode,
    required this.shiftOn,
    required this.alphaOn,
    required this.baseMode,
  });

  Widget _indicator(String text, Color color) {
    return Container(
      margin: const EdgeInsets.only(right: 6),
      padding: const EdgeInsets.symmetric(
        horizontal: 6,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      decoration: BoxDecoration(
        color: const Color(0xFFB7D7A8),

      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.end,

        children: [

          Row(
            children: [

              if (shiftOn)
                _indicator(
                  'SHIFT',
                  Colors.orange,
                ),

              if (alphaOn)
                _indicator(
                  'ALPHA',
                  Colors.red,
                ),

              _indicator(
                angleMode,
                Colors.deepPurple,
              ),

              const SizedBox(width: 6),

              _indicator(
                currentMode,
                Colors.orangeAccent,
              ),
              if (baseMode != null)

                const SizedBox(width: 6),

              if (baseMode != null)

                _indicator(
                  baseMode!,
                  Colors.cyanAccent,
                ),
            ],
          ),

          const SizedBox(height: 15),

          Align(
            alignment: Alignment.centerRight,

            child: Text(
              expression.isEmpty
                  ? '0'
                  : expression,

              style: const TextStyle(
                color: const Color(0xFF1A237E),
                fontSize: 24,
                fontWeight: FontWeight.w500,
              ),

              maxLines: 2,
              textAlign: TextAlign.right,
            ),
          ),

          const SizedBox(height: 25),

          Align(
            alignment: Alignment.centerRight,

            child: Text(
              result.isEmpty ? '0' : result,

              style: const TextStyle(
                color: const Color(0xFF0D1B5E),
                fontSize: 30,
                fontWeight: FontWeight.w600,
              ),

              maxLines: 1,
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}