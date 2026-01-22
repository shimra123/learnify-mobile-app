import 'package:flutter/material.dart';
import 'package:learnify_project03/core/res/colours.dart';

class RoundedButton extends StatelessWidget {
  const RoundedButton({
    required this.label,
    required this.onPressed,
    this.gradient,
    this.labelColour,
    Key? key,
  }) : super(key: key);

  final String label;
  final VoidCallback onPressed;
  final Gradient? gradient;
  final Color? labelColour;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent, // Important for the ink to show through
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(
          4.0,
        ), // Match your desired button rounding
        child: Ink(
          decoration: BoxDecoration(
            gradient:
                gradient ??
                LinearGradient(
                  colors: Colours.buttoncolor,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
            borderRadius: BorderRadius.circular(25.0),
          ),
          child: Container(
            constraints: const BoxConstraints(
              minWidth: double.minPositive,
              minHeight: 50.0,
            ),
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
            ), // Standard button padding
            child: Text(
              label,
              style: TextStyle(
                color: labelColour ?? Colors.black,
                fontWeight:
                    FontWeight.bold, // Often ElevatedButtons have bold text
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// How to use it:
// CustomGradientButton(
//   label: 'My Custom Gradient Button',
//   onPressed: () {
//     print('Button pressed!');
//   },
// )
