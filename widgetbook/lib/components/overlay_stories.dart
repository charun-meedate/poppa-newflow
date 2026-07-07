import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';
import 'package:widgetbook/widgetbook.dart';

// ----------------------------- Bottom sheet -----------------------------

final WidgetbookComponent bottomSheetComponent = WidgetbookComponent(
  name: 'Bottom sheet',
  useCases: [
    WidgetbookUseCase(name: 'Panel preview', builder: _sheetPreview),
    WidgetbookUseCase(name: 'Show (interactive)', builder: _sheetInteractive),
  ],
);

Widget _sampleSheetBody() => Padding(
      padding: const EdgeInsets.symmetric(horizontal: PoppaSpacing.s16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: PoppaSpacing.s8),
          Text('Sheet content goes here.',
              style: PoppaTypography.bodyMdRegular
                  .copyWith(color: PoppaColors.textSecondaryDefault)),
          const SizedBox(height: PoppaSpacing.s16),
          const PoppaButton(label: 'Confirm', fullWidth: true),
          const SizedBox(height: PoppaSpacing.s12),
        ],
      ),
    );

Widget _sheetPreview(BuildContext context) {
  final dark = context.knobs.boolean(label: 'Dark');
  final heading = context.knobs.boolean(label: 'Heading', initialValue: true);
  return ColoredBox(
    color: PoppaColors.surfaceMainTertiary,
    child: Align(
      alignment: Alignment.bottomCenter,
      child: SizedBox(
        width: 390,
        child: PoppaBottomSheet(
          appearance: dark
              ? PoppaBottomSheetAppearance.dark
              : PoppaBottomSheetAppearance.light,
          title: heading ? 'Heading' : null,
          onClose: () {},
          child: _sampleSheetBody(),
        ),
      ),
    ),
  );
}

Widget _sheetInteractive(BuildContext context) {
  return Center(
    child: Builder(
      builder: (ctx) => PoppaButton(
        label: 'Open bottom sheet',
        onPressed: () => showPoppaBottomSheet<void>(
          context: ctx,
          title: 'Heading',
          child: _sampleSheetBody(),
        ),
      ),
    ),
  );
}

// ----------------------------- Modal -----------------------------

final WidgetbookComponent modalComponent = WidgetbookComponent(
  name: 'Modal',
  useCases: [
    WidgetbookUseCase(name: 'Preview', builder: _modalPreview),
    WidgetbookUseCase(name: 'Show (interactive)', builder: _modalInteractive),
  ],
);

Widget _modalPreview(BuildContext context) {
  final info = context.knobs.boolean(label: 'Information layout');
  final showIcon = context.knobs.boolean(label: 'Icon');
  return ColoredBox(
    color: PoppaColors.surfaceOverlay30pct,
    child: Center(
      child: PoppaModal(
        title: 'Heading',
        description: 'Description text that explains the action.',
        type: info ? PoppaModalType.information : PoppaModalType.action,
        showClose: info,
        onClose: () {},
        onPrimary: () {},
        onSecondary: () {},
        icon: showIcon
            ? const Icon(Icons.celebration_rounded,
                size: 64, color: PoppaColors.iconBrandDefault)
            : null,
      ),
    ),
  );
}

Widget _modalInteractive(BuildContext context) {
  return Center(
    child: Builder(
      builder: (ctx) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          PoppaButton(
            label: 'Action modal',
            onPressed: () => showPoppaModal<void>(
              context: ctx,
              title: 'Delete item?',
              description: 'This cannot be undone.',
            ),
          ),
          const SizedBox(width: PoppaSpacing.s12),
          PoppaButton(
            label: 'Info modal',
            type: PoppaButtonType.secondary,
            onPressed: () => showPoppaModal<void>(
              context: ctx,
              title: 'Saved!',
              description: 'Your changes were saved.',
              type: PoppaModalType.information,
              showClose: true,
            ),
          ),
        ],
      ),
    ),
  );
}

// ----------------------------- Nav bar -----------------------------

final WidgetbookComponent navBarComponent = WidgetbookComponent(
  name: 'Navigation bar',
  useCases: [
    WidgetbookUseCase(name: 'Bottom nav', builder: (_) => const _NavDemo()),
  ],
);

class _NavDemo extends StatefulWidget {
  const _NavDemo();
  @override
  State<_NavDemo> createState() => _NavDemoState();
}

class _NavDemoState extends State<_NavDemo> {
  int _index = 0;
  static const _items = [
    PoppaNavBarItem(icon: Icons.home_outlined, activeIcon: Icons.home_rounded, label: 'หน้าแรก'),
    PoppaNavBarItem(icon: Icons.explore_outlined, activeIcon: Icons.explore_rounded, label: 'สำรวจ'),
    PoppaNavBarItem(icon: Icons.calendar_today_outlined, activeIcon: Icons.calendar_today_rounded, label: 'กิจกรรมของฉัน'),
    PoppaNavBarItem(icon: Icons.chat_bubble_outline_rounded, activeIcon: Icons.chat_bubble_rounded, label: 'ข้อความ'),
    PoppaNavBarItem(icon: Icons.person_outline_rounded, activeIcon: Icons.person_rounded, label: 'โปรไฟล์'),
  ];

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainSecondary,
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: Text('Tab: ${_items[_index].label}',
                  style: PoppaTypography.headingH4),
            ),
          ),
          PoppaNavBar(
            items: _items,
            currentIndex: _index,
            onChanged: (i) => setState(() => _index = i),
            bottomInset: 12,
          ),
        ],
      ),
    );
  }
}
