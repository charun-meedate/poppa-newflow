import 'package:flutter/widgets.dart';

import '../../tokens/colors.dart';
import '../../tokens/radius.dart';

/// Color mode of the progress stepper (Figma `Color`: Light / Dark).
enum PoppaStepperColor { light, dark }

/// A pixel-exact Poppa step progress bar.
///
/// Mirrors the Figma "Stepper" page (fileKey 1aHYp1CNL5AHI154KdRCHf): a rounded
/// track with a left-anchored fill that grows in fixed increments. It is a
/// segmented progress bar (NOT a +/- quantity control and NOT numbered circles).
///
/// Light: 4px tall, track #f2f3f5, fill #ff5900 flush to the edges.
/// Dark: 6px tall, track #662400 with a 1px brown ring, white #ffffff fill.
/// Partial progress rounds the left corners only; full progress rounds all.
class PoppaStepper extends StatelessWidget {
  const PoppaStepper({
    super.key,
    required this.totalSteps,
    required this.currentStep,
    this.color = PoppaStepperColor.light,
    this.width = 160,
  })  : assert(totalSteps > 0, 'totalSteps must be > 0'),
        assert(currentStep >= 0, 'currentStep must be >= 0');

  /// Number of steps (Figma ships 4-step and 5-step sets).
  final int totalSteps;

  /// Steps completed (1..totalSteps). Clamped to range.
  final int currentStep;

  final PoppaStepperColor color;

  /// Logical track length (Figma uses 160).
  final double width;

  @override
  Widget build(BuildContext context) {
    final bool dark = color == PoppaStepperColor.dark;
    final double inset = dark ? 1 : 0;
    final double trackHeight = dark ? 6 : 4;
    const double fillHeight = 4;

    final Color trackColor = dark
        ? PoppaColors.surfaceBrandSolidStrong800 // #662400
        : PoppaColors.surfaceMainSecondary; // #f2f3f5
    final Color fillColor = dark
        ? PoppaColors.surfaceMainPrimary // #ffffff
        : PoppaColors.surfaceBrandSolidDefault; // #ff5900

    final int clamped = currentStep.clamp(0, totalSteps);
    final double innerWidth = width - inset * 2;
    final double fillWidth = innerWidth * (clamped / totalSteps);
    final bool full = clamped >= totalSteps;

    final BorderRadius fillRadius = full
        ? BorderRadius.circular(PoppaRadius.r24)
        : const BorderRadius.horizontal(left: Radius.circular(PoppaRadius.r24));

    return Container(
      width: width,
      height: trackHeight,
      padding: EdgeInsets.all(inset),
      decoration: BoxDecoration(
        color: trackColor,
        borderRadius: BorderRadius.circular(PoppaRadius.r24),
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Container(
          width: fillWidth,
          height: fillHeight,
          decoration: BoxDecoration(
            color: fillColor,
            borderRadius: fillRadius,
          ),
        ),
      ),
    );
  }
}
