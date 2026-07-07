import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';
import 'package:widgetbook/widgetbook.dart';

// --------------------------- Top navigation bar ---------------------------

final WidgetbookComponent topNavComponent = WidgetbookComponent(
  name: 'Top navigation bar',
  useCases: [
    WidgetbookUseCase(name: 'Playground', builder: _topNavPlayground),
    WidgetbookUseCase(name: 'Gallery', builder: _topNavGallery),
  ],
);

enum _NavType { single, detail, dropdown }

Widget _topNavPlayground(BuildContext context) {
  final appearance = context.knobs.object.dropdown<PoppaTopNavAppearance>(
      label: 'Appearance', options: PoppaTopNavAppearance.values, labelBuilder: (a) => a.name);
  final alignment = context.knobs.object.dropdown<PoppaTopNavAlignment>(
      label: 'Alignment', options: PoppaTopNavAlignment.values, labelBuilder: (a) => a.name);
  final type = context.knobs.object.dropdown<_NavType>(
      label: 'Heading type', options: _NavType.values, labelBuilder: (t) => t.name);
  final showLeading = context.knobs.boolean(label: 'Leading', initialValue: true);
  final showTrailing = context.knobs.boolean(label: 'Trailing', initialValue: true);

  final dark = appearance == PoppaTopNavAppearance.dark;
  return ColoredBox(
    color: dark ? PoppaColors.surfaceStrongPrimary : PoppaColors.surfaceMainPrimary,
    child: Align(
      alignment: Alignment.topCenter,
      child: SizedBox(
        width: 390,
        child: PoppaTopNavBar(
          appearance: appearance,
          alignment: alignment,
          title: 'Heading',
          subtitle: type == _NavType.detail ? 'Detail' : null,
          isDropdown: type == _NavType.dropdown,
          leadingIcon: showLeading ? Icons.arrow_back_rounded : null,
          onLeading: showLeading ? () {} : null,
          trailingIcon: showTrailing ? Icons.close_rounded : null,
          onTrailing: showTrailing ? () {} : null,
        ),
      ),
    ),
  );
}

Widget _topNavGallery(BuildContext context) {
  Widget bar(String label, Widget child, {bool dark = false}) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: PoppaSpacing.s8),
            child: Text(label,
                style: PoppaTypography.bodyXsRegular
                    .copyWith(color: PoppaColors.textTertiaryDefault)),
          ),
          ColoredBox(
            color: dark ? PoppaColors.surfaceStrongPrimary : PoppaColors.surfaceMainPrimary,
            child: SizedBox(width: 390, child: child),
          ),
        ],
      );

  return ColoredBox(
    color: PoppaColors.surfaceMainSecondary,
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(PoppaSpacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          bar('Center · Single', PoppaTopNavBar(title: 'Heading', onLeading: () {}, onTrailing: () {})),
          bar('Left · Single', PoppaTopNavBar(title: 'Heading', alignment: PoppaTopNavAlignment.left, onLeading: () {}, onTrailing: () {})),
          bar('Center · Detail', PoppaTopNavBar(title: 'Heading', subtitle: 'Detail', onLeading: () {}, onTrailing: () {})),
          bar('Center · Dropdown', PoppaTopNavBar(title: 'Heading', isDropdown: true, onLeading: () {}, onTrailing: () {})),
          bar('Dark · Single', PoppaTopNavBar(title: 'Heading', appearance: PoppaTopNavAppearance.dark, onLeading: () {}, onTrailing: () {}), dark: true),
        ],
      ),
    ),
  );
}

// --------------------------- Overlay ---------------------------

final WidgetbookComponent overlayComponent = WidgetbookComponent(
  name: 'Overlay',
  useCases: [
    WidgetbookUseCase(name: 'Scrim levels', builder: _overlay),
  ],
);

Widget _overlay(BuildContext context) {
  Widget tile(String label, PoppaOverlayOpacity o) => Column(
        children: [
          SizedBox(
            width: 120,
            height: 120,
            child: Stack(
              fit: StackFit.expand,
              children: [
                DecoratedBox(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFFF7A33), Color(0xFF155DFC)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
                PoppaOverlay(opacity: o),
              ],
            ),
          ),
          const SizedBox(height: PoppaSpacing.s6),
          Text(label, style: PoppaTypography.bodySmMedium),
        ],
      );

  return ColoredBox(
    color: PoppaColors.surfaceMainPrimary,
    child: Center(
      child: Wrap(
        spacing: PoppaSpacing.s24,
        runSpacing: PoppaSpacing.s24,
        children: [
          tile('10%', PoppaOverlayOpacity.o10),
          tile('30%', PoppaOverlayOpacity.o30),
          tile('50%', PoppaOverlayOpacity.o50),
        ],
      ),
    ),
  );
}
