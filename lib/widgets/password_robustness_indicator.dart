import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roll42/colors.dart';

class PasswordRobustnessIndicator extends StatefulWidget {
  const PasswordRobustnessIndicator({super.key, required this.robustness})
    : assert(
        robustness >= 0 && robustness <= 3,
        'The robustness value must be between 0 (weakest) and 3 (strongest)',
      );

  /// Current robustness level. Ranges from 0 (weakest) to 3 (strongest).
  final int robustness;

  @override
  State<PasswordRobustnessIndicator> createState() =>
      _PasswordRobustnessIndicatorState();
}

class _PasswordRobustnessIndicatorState
    extends State<PasswordRobustnessIndicator> {
  final List<Color> robustnessColors = [
    const Color.fromARGB(255, 255, 0, 0),
    const Color.fromARGB(255, 255, 128, 0),
    const Color.fromARGB(255, 0, 128, 0),
    const Color.fromARGB(255, 0, 255, 0),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ...List<Widget>.generate(4, (index) {
          return Container(
            width: 56,
            height: 6,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              color: index <= widget.robustness
                  ? robustnessColors[widget.robustness]
                  : AppColors.backgroundRaised,
              borderRadius: const BorderRadius.all(Radius.circular(3)),
            ),
          );
        }),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            'Robuste',
            style: TextStyle(color: robustnessColors[widget.robustness]),
          ),
        ),
      ],
    );
  }
}
