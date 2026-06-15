import 'package:flutter/material.dart';

class BaseNDialog extends StatelessWidget {

  final Function(String)
  onBaseSelected;

  const BaseNDialog({
    super.key,
    required this.onBaseSelected,
  });

  Widget baseButton({
    required BuildContext context,
    required String label,
  }) {

    return GestureDetector(

      onTap: () {

        onBaseSelected(label);

      },

      child: Container(

        width: double.infinity,

        padding: const EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 10,
        ),

        margin: const EdgeInsets.only(
          bottom: 10,
        ),

        decoration: BoxDecoration(

          color: Colors.transparent,

          borderRadius:
          BorderRadius.circular(8),
        ),

        child: Text(

          label,

          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {

    return Dialog(

      backgroundColor:
      const Color(0xFF1F1F1F),

      child: Padding(

        padding:
        const EdgeInsets.all(16),

        child: Column(

          mainAxisSize:
          MainAxisSize.min,

          children: [

            const Text(
              'BASE-N',

              style: TextStyle(
                color: Colors.orange,
                fontSize: 24,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            baseButton(
              context: context,
              label: 'BIN',
            ),

            baseButton(
              context: context,
              label: 'OCT',
            ),

            baseButton(
              context: context,
              label: 'DEC',
            ),

            baseButton(
              context: context,
              label: 'HEX',
            ),
          ],
        ),
      ),
    );
  }
}