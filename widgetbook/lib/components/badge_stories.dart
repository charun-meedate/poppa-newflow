import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';
import 'package:widgetbook/widgetbook.dart';

final WidgetbookComponent badgeComponent = WidgetbookComponent(
  name: 'Badge',
  useCases: [
    WidgetbookUseCase(name: 'Playground', builder: _playground),
    WidgetbookUseCase(name: 'Gallery · all types × styles', builder: _gallery),
  ],
);

Widget _playground(BuildContext context) {
  final type = context.knobs.object.dropdown<PoppaBadgeType>(
    label: 'Type', options: PoppaBadgeType.values, labelBuilder: (t) => t.name);
  final size = context.knobs.object.dropdown<PoppaBadgeSize>(
    label: 'Size', options: PoppaBadgeSize.values, labelBuilder: (s) => s.name);
  final style = context.knobs.object.dropdown<PoppaBadgeStyle>(
    label: 'Style', options: PoppaBadgeStyle.values, labelBuilder: (s) => s.name);
  final label = context.knobs.string(label: 'Label', initialValue: 'Label');

  return ColoredBox(
    color: PoppaColors.surfaceMainSecondary,
    child: Center(child: PoppaBadge(label: label, type: type, size: size, style: style)),
  );
}

Widget _gallery(BuildContext context) {
  return ColoredBox(
    color: PoppaColors.surfaceMainSecondary,
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(PoppaSpacing.s24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final style in PoppaBadgeStyle.values) ...[
            Padding(
              padding: const EdgeInsets.only(top: PoppaSpacing.s16, bottom: PoppaSpacing.s8),
              child: Text(style.name,
                  style: PoppaTypography.bodyXsRegular
                      .copyWith(color: PoppaColors.textTertiaryDefault)),
            ),
            Wrap(
              spacing: PoppaSpacing.s12,
              runSpacing: PoppaSpacing.s12,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                for (final type in PoppaBadgeType.values) ...[
                  PoppaBadge(label: type.name, type: type, style: style, size: PoppaBadgeSize.md),
                  PoppaBadge(label: type.name, type: type, style: style, size: PoppaBadgeSize.sm),
                ],
              ],
            ),
          ],
        ],
      ),
    ),
  );
}
