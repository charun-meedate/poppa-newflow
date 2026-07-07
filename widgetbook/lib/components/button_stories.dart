import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';
import 'package:widgetbook/widgetbook.dart';

String _typeLabel(PoppaButtonType t) => switch (t) {
      PoppaButtonType.primary => 'Primary',
      PoppaButtonType.secondary => 'Secondary',
      PoppaButtonType.ghostBrand => 'Ghost-Brand',
      PoppaButtonType.ghost => 'Ghost',
      PoppaButtonType.danger => 'Danger',
      PoppaButtonType.outlineBrand => 'Outline-Brand',
      PoppaButtonType.outlineBlack => 'Outline-Black',
      PoppaButtonType.outlineWhite => 'Outline-White',
    };

String _sizeLabel(PoppaButtonSize s) => switch (s) {
      PoppaButtonSize.large => 'Large',
      PoppaButtonSize.medium => 'Medium',
      PoppaButtonSize.small => 'Small',
      PoppaButtonSize.extraSmall => 'Extra Small',
    };

/// Outline-White needs a dark backdrop to be visible.
bool _needsDark(PoppaButtonType t) => t == PoppaButtonType.outlineWhite;

final WidgetbookComponent buttonComponent = WidgetbookComponent(
  name: 'Button',
  useCases: [
    WidgetbookUseCase(name: 'Playground', builder: _playground),
    WidgetbookUseCase(name: 'Gallery · all types × sizes', builder: _gallery),
    WidgetbookUseCase(name: 'States · default vs disabled', builder: _states),
    WidgetbookUseCase(name: 'Icon only', builder: _iconOnly),
  ],
);

Widget _playground(BuildContext context) {
  final PoppaButtonType type = context.knobs.object.dropdown<PoppaButtonType>(
    label: 'Type',
    options: PoppaButtonType.values,
    initialOption: PoppaButtonType.primary,
    labelBuilder: _typeLabel,
  );
  final PoppaButtonSize size = context.knobs.object.dropdown<PoppaButtonSize>(
    label: 'Size',
    options: PoppaButtonSize.values,
    initialOption: PoppaButtonSize.large,
    labelBuilder: _sizeLabel,
  );
  final String label =
      context.knobs.string(label: 'Label', initialValue: 'Button');
  final bool leadingIcon =
      context.knobs.boolean(label: 'Leading icon', initialValue: false);
  final bool enabled =
      context.knobs.boolean(label: 'Enabled', initialValue: true);
  final bool notification =
      context.knobs.boolean(label: 'Notification (primary)');

  return ColoredBox(
    color: _needsDark(type)
        ? PoppaColors.surfaceStrongPrimary
        : PoppaColors.surfaceMainPrimary,
    child: Center(
      child: PoppaButton(
        label: label,
        type: type,
        size: size,
        leadingIcon: leadingIcon ? Icons.add_rounded : null,
        enabled: enabled,
        notificationLabel: notification ? '9+' : null,
        onPressed: () {},
      ),
    ),
  );
}

Widget _gallery(BuildContext context) {
  return _Board(
    children: [
      for (final type in PoppaButtonType.values)
        _Section(
          title: _typeLabel(type),
          dark: _needsDark(type),
          child: Wrap(
            spacing: PoppaSpacing.s16,
            runSpacing: PoppaSpacing.s16,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              for (final size in PoppaButtonSize.values)
                PoppaButton(
                  label: _sizeLabel(size),
                  type: type,
                  size: size,
                  onPressed: () {},
                ),
            ],
          ),
        ),
    ],
  );
}

Widget _states(BuildContext context) {
  return _Board(
    children: [
      for (final type in PoppaButtonType.values)
        _Section(
          title: _typeLabel(type),
          dark: _needsDark(type),
          child: Wrap(
            spacing: PoppaSpacing.s16,
            runSpacing: PoppaSpacing.s16,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              PoppaButton(label: 'Default', type: type, onPressed: () {}),
              PoppaButton(label: 'Disabled', type: type, enabled: false),
              if (type == PoppaButtonType.primary)
                const PoppaButton(
                  label: 'Disabled-Dark',
                  enabled: false,
                  disabledDark: true,
                ),
              if (type == PoppaButtonType.primary)
                PoppaButton(
                  label: 'Notification',
                  notificationLabel: '9+',
                  onPressed: () {},
                ),
            ],
          ),
        ),
    ],
  );
}

Widget _iconOnly(BuildContext context) {
  return _Board(
    children: [
      for (final type in PoppaButtonType.values)
        _Section(
          title: _typeLabel(type),
          dark: _needsDark(type),
          child: Wrap(
            spacing: PoppaSpacing.s16,
            runSpacing: PoppaSpacing.s16,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              for (final size in PoppaButtonSize.values)
                PoppaButton.icon(
                  icon: Icons.favorite_rounded,
                  type: type,
                  size: size,
                  onPressed: () {},
                ),
            ],
          ),
        ),
    ],
  );
}

class _Board extends StatelessWidget {
  const _Board({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainSecondary,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(PoppaSpacing.s24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: children,
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child, this.dark = false});
  final String title;
  final Widget child;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: PoppaSpacing.s16),
      padding: const EdgeInsets.all(PoppaSpacing.s16),
      decoration: BoxDecoration(
        color: dark
            ? PoppaColors.surfaceStrongPrimary
            : PoppaColors.surfaceMainPrimary,
        borderRadius: PoppaRadius.br12,
        border: Border.all(color: PoppaColors.borderMainTertiary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: PoppaTypography.headingH6.copyWith(
              color: dark
                  ? PoppaColors.textPrimaryInverse
                  : PoppaColors.textPrimaryDefault,
            ),
          ),
          const SizedBox(height: PoppaSpacing.s12),
          child,
        ],
      ),
    );
  }
}
