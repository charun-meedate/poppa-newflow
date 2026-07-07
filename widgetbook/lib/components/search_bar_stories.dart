import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';
import 'package:widgetbook/widgetbook.dart';

final WidgetbookComponent searchBarComponent = WidgetbookComponent(
  name: 'Search bar',
  useCases: [
    WidgetbookUseCase(name: 'Playground', builder: _playground),
    WidgetbookUseCase(name: 'States', builder: (_) => const _SearchStates()),
  ],
);

Widget _playground(BuildContext context) {
  final size = context.knobs.object.dropdown<PoppaSearchBarSize>(
      label: 'Size', options: PoppaSearchBarSize.values, labelBuilder: (s) => s.name);
  final appearance = context.knobs.object.dropdown<PoppaSearchBarAppearance>(
      label: 'Appearance',
      options: PoppaSearchBarAppearance.values,
      labelBuilder: (a) => a.name);
  final placeholder =
      context.knobs.string(label: 'Placeholder', initialValue: 'Search');
  final error = context.knobs.string(label: 'Error text', initialValue: '');
  final enabled = context.knobs.boolean(label: 'Enabled', initialValue: true);

  return ColoredBox(
    color: PoppaColors.surfaceMainPrimary,
    child: Center(
      child: SizedBox(
        width: 358,
        child: PoppaSearchBar(
          size: size,
          appearance: appearance,
          placeholder: placeholder,
          errorText: error.isEmpty ? null : error,
          enabled: enabled,
        ),
      ),
    ),
  );
}

class _SearchStates extends StatefulWidget {
  const _SearchStates();
  @override
  State<_SearchStates> createState() => _SearchStatesState();
}

class _SearchStatesState extends State<_SearchStates> {
  final _filled = TextEditingController(text: 'Poppa');
  final _error = TextEditingController(text: 'Poppa');

  @override
  void dispose() {
    _filled.dispose();
    _error.dispose();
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
                for (final appearance in PoppaSearchBarAppearance.values) ...[
                  _label(appearance.name),
                  _row('Default', PoppaSearchBar(appearance: appearance)),
                  _row('Filled',
                      PoppaSearchBar(appearance: appearance, controller: _filled)),
                  _row('Disabled',
                      PoppaSearchBar(appearance: appearance, enabled: false)),
                  _row(
                      'Error',
                      PoppaSearchBar(
                          appearance: appearance,
                          controller: _error,
                          errorText: 'Something went wrong')),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _label(String t) => Padding(
        padding: const EdgeInsets.only(top: PoppaSpacing.s16, bottom: PoppaSpacing.s8),
        child: Text(t,
            style: PoppaTypography.bodySmBold
                .copyWith(color: PoppaColors.textSecondaryDefault)),
      );

  Widget _row(String title, Widget child) => Padding(
        padding: const EdgeInsets.only(bottom: PoppaSpacing.s16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: PoppaTypography.bodyXsRegular
                    .copyWith(color: PoppaColors.textTertiaryDefault)),
            const SizedBox(height: PoppaSpacing.s6),
            child,
          ],
        ),
      );
}
