import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';
import 'package:widgetbook/widgetbook.dart';

final WidgetbookComponent stepperComponent = WidgetbookComponent(
  name: 'Stepper (progress)',
  useCases: [
    WidgetbookUseCase(name: 'Playground', builder: _playground),
    WidgetbookUseCase(name: 'Gallery', builder: _gallery),
  ],
);

Widget _playground(BuildContext context) {
  final total = context.knobs.object.dropdown<int>(
      label: 'Total steps', options: const [4, 5], initialOption: 5);
  final current = context.knobs.object.dropdown<int>(
      label: 'Current step',
      options: const [0, 1, 2, 3, 4, 5],
      initialOption: 2);
  final color = context.knobs.object.dropdown<PoppaStepperColor>(
      label: 'Color', options: PoppaStepperColor.values, labelBuilder: (c) => c.name);

  final dark = color == PoppaStepperColor.dark;
  return ColoredBox(
    color: dark ? PoppaColors.surfaceStrongPrimary : PoppaColors.surfaceMainPrimary,
    child: Center(
      child: PoppaStepper(totalSteps: total, currentStep: current, color: color),
    ),
  );
}

Widget _gallery(BuildContext context) {
  Widget set(int total, PoppaStepperColor color) {
    final dark = color == PoppaStepperColor.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: PoppaSpacing.s16),
      padding: const EdgeInsets.all(PoppaSpacing.s24),
      decoration: BoxDecoration(
        color: dark ? PoppaColors.surfaceStrongPrimary : PoppaColors.surfaceMainPrimary,
        borderRadius: PoppaRadius.br12,
        border: Border.all(color: PoppaColors.borderMainTertiary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$total steps · ${color.name}',
              style: PoppaTypography.bodySmBold.copyWith(
                  color: dark
                      ? PoppaColors.textPrimaryInverse
                      : PoppaColors.textPrimaryDefault)),
          const SizedBox(height: PoppaSpacing.s12),
          for (int i = 1; i <= total; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: PoppaSpacing.s12),
              child: PoppaStepper(totalSteps: total, currentStep: i, color: color),
            ),
        ],
      ),
    );
  }

  return ColoredBox(
    color: PoppaColors.surfaceMainSecondary,
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(PoppaSpacing.s24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          set(5, PoppaStepperColor.light),
          set(5, PoppaStepperColor.dark),
          set(4, PoppaStepperColor.light),
          set(4, PoppaStepperColor.dark),
        ],
      ),
    ),
  );
}
