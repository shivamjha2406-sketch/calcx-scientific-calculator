import 'package:flutter/material.dart';

import '../models/calc_mode.dart';

class ModeDialog extends StatelessWidget {

  final Function(CalcMode)
  onModeSelected;

  const ModeDialog({
    super.key,
    required this.onModeSelected,
  });

  Widget modeButton({
    required BuildContext context,
    required String text,
    required CalcMode mode,
  }) {

    return ListTile(

      title: Text(
        text,

        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),

      onTap: () {

        onModeSelected(mode);
      },


    );
  }

  @override
  Widget build(BuildContext context) {

    return Dialog(

      backgroundColor:
      const Color(0xFF1F1F1F),

      child: Padding(

        padding:
        const EdgeInsets.all(12),

        child: Column(

          mainAxisSize:
          MainAxisSize.min,

          children: [

            const Text(
              'MODE',

              style: TextStyle(
                color: Colors.orange,
                fontSize: 24,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            modeButton(
              context: context,
              text: '1: COMP',
              mode: CalcMode.comp,
            ),

            modeButton(
              context: context,
              text: '2: CMPLX',
              mode: CalcMode.cmplx,
            ),

            modeButton(
              context: context,
              text: '3: STAT',
              mode: CalcMode.stat,
            ),

            modeButton(
              context: context,
              text: '4: BASE-N',
              mode: CalcMode.baseN,
            ),

            modeButton(
              context: context,
              text: '5: EQN',
              mode: CalcMode.equation,
            ),

            modeButton(
              context: context,
              text: '6: MATRIX',
              mode: CalcMode.matrix,
            ),

            modeButton(
              context: context,
              text: '7: VECTOR',
              mode: CalcMode.vector,
            ),

            modeButton(
              context: context,
              text: '8: TABLE',
              mode: CalcMode.table,
            ),
          ],
        ),
      ),
    );
  }
}