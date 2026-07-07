import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';
import 'package:widgetbook/widgetbook.dart';

final WidgetbookComponent inputComponent = WidgetbookComponent(
  name: 'Input',
  useCases: [
    WidgetbookUseCase(name: 'Playground', builder: _playground),
    WidgetbookUseCase(name: 'States', builder: (_) => const _InputStates()),
  ],
);

Widget _playground(BuildContext context) {
  final String label = context.knobs.string(label: 'Label', initialValue: 'Email');
  final bool required = context.knobs.boolean(label: 'Required', initialValue: true);
  final String placeholder =
      context.knobs.string(label: 'Placeholder', initialValue: 'Input');
  final String error = context.knobs.string(label: 'Error text', initialValue: '');
  final bool enabled = context.knobs.boolean(label: 'Enabled', initialValue: true);

  return _Frame(
    child: PoppaInput(
      label: label.isEmpty ? null : label,
      required: required,
      placeholder: placeholder,
      errorText: error.isEmpty ? null : error,
      enabled: enabled,
    ),
  );
}

class _InputStates extends StatefulWidget {
  const _InputStates();
  @override
  State<_InputStates> createState() => _InputStatesState();
}

class _InputStatesState extends State<_InputStates> {
  final TextEditingController _filled = TextEditingController(text: 'poppa@7solutions.co.th');
  final TextEditingController _errorFilled = TextEditingController(text: 'not-an-email');

  @override
  void dispose() {
    _filled.dispose();
    _errorFilled.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainSecondary,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(PoppaSpacing.s24),
        child: Center(
          child: SizedBox(
            width: 358,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _row('Default (empty)',
                    const PoppaInput(label: 'Email', required: true, placeholder: 'Input')),
                _row('Filled',
                    PoppaInput(label: 'Email', placeholder: 'Input', controller: _filled)),
                _row('Disabled',
                    const PoppaInput(label: 'Email', placeholder: 'Input', enabled: false)),
                _row('Error',
                    PoppaInput(
                        label: 'Email',
                        required: true,
                        placeholder: 'Input',
                        controller: _errorFilled,
                        errorText: 'Please enter a valid email')),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _row(String title, Widget child) => Padding(
        padding: const EdgeInsets.only(bottom: PoppaSpacing.s24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: PoppaTypography.bodyXsRegular
                    .copyWith(color: PoppaColors.textTertiaryDefault)),
            const SizedBox(height: PoppaSpacing.s8),
            child,
          ],
        ),
      );
}

class _Frame extends StatelessWidget {
  const _Frame({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(PoppaSpacing.s24),
          child: SizedBox(width: 358, child: child),
        ),
      ),
    );
  }
}
