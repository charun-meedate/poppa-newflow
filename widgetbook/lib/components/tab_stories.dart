import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';
import 'package:widgetbook/widgetbook.dart';

final WidgetbookComponent tabComponent = WidgetbookComponent(
  name: 'Tab',
  useCases: [
    WidgetbookUseCase(name: 'Playground', builder: _playground),
    WidgetbookUseCase(name: 'Underline · gallery', builder: _underlineGallery),
    WidgetbookUseCase(name: 'Icon tabs', builder: _iconTabs),
    WidgetbookUseCase(name: 'Tab bar', builder: (_) => const _TabBarDemo()),
  ],
);

Widget _playground(BuildContext context) {
  final theme = context.knobs.object.dropdown<PoppaTabTheme>(
    label: 'Theme',
    options: PoppaTabTheme.values,
    labelBuilder: (t) => t.name,
  );
  final size = context.knobs.object.dropdown<PoppaTabSize>(
    label: 'Size',
    options: PoppaTabSize.values,
    labelBuilder: (s) => s.name,
  );
  final align = context.knobs.object.dropdown<PoppaTabIconAlignment>(
    label: 'Icon alignment',
    options: PoppaTabIconAlignment.values,
    labelBuilder: (a) => a.name,
  );
  final label = context.knobs.string(label: 'Label', initialValue: 'Tab');
  final selected = context.knobs.boolean(label: 'Selected', initialValue: true);
  final notif = context.knobs.boolean(label: 'Notification');

  return ColoredBox(
    color: PoppaColors.surfaceMainPrimary,
    child: Center(
      child: PoppaTab(
        label: label,
        theme: theme,
        size: size,
        iconAlignment: align,
        selected: selected,
        icon: Icons.home_outlined,
        activeIcon: Icons.home_rounded,
        notificationLabel: notif ? '1' : null,
        onTap: () {},
      ),
    ),
  );
}

Widget _underlineGallery(BuildContext context) {
  Widget pair(PoppaTabTheme theme, PoppaTabSize size) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          PoppaTab(label: 'Default', theme: theme, size: size),
          const SizedBox(width: PoppaSpacing.s16),
          PoppaTab(label: 'Active', theme: theme, size: size, selected: true),
        ],
      );

  return _Board(children: [
    _label('Neutral · Medium'), pair(PoppaTabTheme.neutral, PoppaTabSize.medium),
    _label('Neutral · Small'), pair(PoppaTabTheme.neutral, PoppaTabSize.small),
    _label('Brand · Medium'), pair(PoppaTabTheme.brand, PoppaTabSize.medium),
    _label('Brand · Small'), pair(PoppaTabTheme.brand, PoppaTabSize.small),
  ]);
}

Widget _iconTabs(BuildContext context) {
  return _Board(children: [
    _label('Vertical (icon above)'),
    Row(mainAxisSize: MainAxisSize.min, children: [
      const PoppaTab(
          label: 'Home',
          iconAlignment: PoppaTabIconAlignment.vertical,
          size: PoppaTabSize.small,
          icon: Icons.home_outlined),
      const SizedBox(width: PoppaSpacing.s24),
      const PoppaTab(
          label: 'Home',
          iconAlignment: PoppaTabIconAlignment.vertical,
          size: PoppaTabSize.small,
          selected: true,
          icon: Icons.home_outlined,
          activeIcon: Icons.home_rounded),
      const SizedBox(width: PoppaSpacing.s24),
      const PoppaTab(
          label: 'Alerts',
          iconAlignment: PoppaTabIconAlignment.vertical,
          size: PoppaTabSize.small,
          icon: Icons.notifications_outlined,
          notificationLabel: '1'),
    ]),
    _label('Horizontal (icon before)'),
    Row(mainAxisSize: MainAxisSize.min, children: [
      const PoppaTab(
          label: 'Home',
          iconAlignment: PoppaTabIconAlignment.horizontal,
          size: PoppaTabSize.small,
          icon: Icons.home_outlined),
      const SizedBox(width: PoppaSpacing.s24),
      const PoppaTab(
          label: 'Home',
          iconAlignment: PoppaTabIconAlignment.horizontal,
          size: PoppaTabSize.small,
          selected: true,
          icon: Icons.home_outlined,
          activeIcon: Icons.home_rounded),
    ]),
  ]);
}

class _TabBarDemo extends StatefulWidget {
  const _TabBarDemo();
  @override
  State<_TabBarDemo> createState() => _TabBarDemoState();
}

class _TabBarDemoState extends State<_TabBarDemo> {
  int _index = 0;
  static const _labels = ['Overview', 'Activity', 'Settings'];

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Padding(
        padding: const EdgeInsets.all(PoppaSpacing.s24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PoppaTabBar(
              tabs: [
                for (int i = 0; i < _labels.length; i++)
                  PoppaTab(
                    label: _labels[i],
                    selected: _index == i,
                    onTap: () => setState(() => _index = i),
                  ),
              ],
            ),
            const SizedBox(height: PoppaSpacing.s24),
            Text('Selected: ${_labels[_index]}',
                style: PoppaTypography.bodyMdRegular),
          ],
        ),
      ),
    );
  }
}

Widget _label(String t) => Padding(
      padding: const EdgeInsets.only(top: PoppaSpacing.s16, bottom: PoppaSpacing.s8),
      child: Text(t,
          style: PoppaTypography.bodyXsRegular
              .copyWith(color: PoppaColors.textTertiaryDefault)),
    );

class _Board extends StatelessWidget {
  const _Board({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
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
