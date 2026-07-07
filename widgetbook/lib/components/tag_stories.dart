import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';
import 'package:widgetbook/widgetbook.dart';

final WidgetbookComponent tagComponent = WidgetbookComponent(
  name: 'Tag',
  useCases: [
    WidgetbookUseCase(name: 'Playground', builder: _playground),
    WidgetbookUseCase(name: 'Gallery', builder: _gallery),
  ],
);

Widget _playground(BuildContext context) {
  final family = context.knobs.object.dropdown<PoppaTagFamily>(
    label: 'Family', options: PoppaTagFamily.values, labelBuilder: (f) => f.name);
  final size = context.knobs.object.dropdown<PoppaTagSize>(
    label: 'Size', options: PoppaTagSize.values, labelBuilder: (s) => s.name);
  final selected = context.knobs.boolean(label: 'Selected');
  final withIcon = context.knobs.boolean(label: 'Leading icon', initialValue: true);
  final label = context.knobs.string(label: 'Label', initialValue: 'Tag');

  return ColoredBox(
    color: PoppaColors.surfaceMainPrimary,
    child: Center(
      child: PoppaTag(
        label: label,
        family: family,
        size: size,
        selected: selected,
        icon: withIcon ? Icons.wb_sunny_outlined : null,
        onTap: () {},
      ),
    ),
  );
}

Widget _gallery(BuildContext context) {
  Widget group(String title, PoppaTagFamily family) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: PoppaSpacing.s16, bottom: PoppaSpacing.s8),
            child: Text(title,
                style: PoppaTypography.bodyXsRegular
                    .copyWith(color: PoppaColors.textTertiaryDefault)),
          ),
          Wrap(
            spacing: PoppaSpacing.s12,
            runSpacing: PoppaSpacing.s12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              for (final size in PoppaTagSize.values)
                for (final selected in [false, true])
                  for (final withIcon in [true, false])
                    PoppaTag(
                      label: '${size.name}${selected ? ' · sel' : ''}',
                      family: family,
                      size: size,
                      selected: selected,
                      icon: withIcon ? Icons.wb_sunny_outlined : null,
                    ),
            ],
          ),
        ],
      );

  return ColoredBox(
    color: PoppaColors.surfaceMainPrimary,
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(PoppaSpacing.s24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          group('Brand', PoppaTagFamily.brand),
          group('Black', PoppaTagFamily.black),
        ],
      ),
    ),
  );
}
