import 'package:flutter/material.dart';

import '../../tokens/colors.dart';
import '../../tokens/radius.dart';
import '../../tokens/spacing.dart';
import '../../tokens/typography.dart';

/// Color theme of a tab (Figma: "Tab-Black" vs "Tab-Brand").
enum PoppaTabTheme { neutral, brand }

/// Tab size (Figma: Medium / Small). Icon-aligned tabs are Small only.
enum PoppaTabSize { medium, small }

/// Where the icon sits relative to the label (Figma: Icon Alignment).
/// [none] = text-only with an underline indicator.
/// [vertical] = icon above label, [horizontal] = icon before label — both
/// signal selection with bold text + a filled icon (no underline).
enum PoppaTabIconAlignment { none, vertical, horizontal }

/// A single Poppa tab item.
///
/// Mirrors the Figma "Tab" page (fileKey 1aHYp1CNL5AHI154KdRCHf): underline
/// system, neutral/brand themes. Selected text is bold; `none` alignment draws
/// a 2px underline (painted as an overlay so it never shifts layout).
class PoppaTab extends StatelessWidget {
  const PoppaTab({
    super.key,
    required this.label,
    this.selected = false,
    this.size = PoppaTabSize.medium,
    this.iconAlignment = PoppaTabIconAlignment.none,
    this.icon,
    this.activeIcon,
    this.theme = PoppaTabTheme.neutral,
    this.notificationLabel,
    this.onTap,
  });

  final String label;
  final bool selected;
  final PoppaTabSize size;
  final PoppaTabIconAlignment iconAlignment;

  /// Outline icon (shown when not selected). Required for icon-aligned tabs.
  final IconData? icon;

  /// Filled icon shown when selected. Falls back to [icon] when null.
  final IconData? activeIcon;

  final PoppaTabTheme theme;

  /// Optional rose notification badge (Figma: Notification=True).
  final String? notificationLabel;

  final VoidCallback? onTap;

  Color get _contentColor {
    if (selected && theme == PoppaTabTheme.brand) {
      return PoppaColors.textBrandDefault; // #ff5900
    }
    return PoppaColors.textPrimaryDefault; // #030712
  }

  Color get _underlineColor => theme == PoppaTabTheme.brand
      ? PoppaColors.borderBrandDefault // #ff5900
      : PoppaColors.borderStrongPrimary; // #171717

  @override
  Widget build(BuildContext context) {
    final Widget body = switch (iconAlignment) {
      PoppaTabIconAlignment.none => _buildUnderlineTab(),
      PoppaTabIconAlignment.vertical => _buildIconTab(vertical: true),
      PoppaTabIconAlignment.horizontal => _buildIconTab(vertical: false),
    };

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: body,
      ),
    );
  }

  // ----- none: text + underline -----
  Widget _buildUnderlineTab() {
    final bool medium = size == PoppaTabSize.medium;
    final double outerPadH = medium ? PoppaSpacing.s8 : PoppaSpacing.s4;
    final double indPadH = medium ? PoppaSpacing.s12 : PoppaSpacing.s8;
    final double indPadV = medium ? PoppaSpacing.s12 : PoppaSpacing.s10;
    final TextStyle style = selected
        ? (medium ? PoppaTypography.headingH5 : PoppaTypography.headingH6)
        : (medium
            ? PoppaTypography.bodyMdRegular
            : PoppaTypography.bodySmRegular);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: outerPadH),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: indPadH, vertical: indPadV),
        // foregroundDecoration paints OVER content without affecting height,
        // so the 2px underline never shifts the 44/36 tab height.
        foregroundDecoration: selected
            ? BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: _underlineColor, width: 2),
                ),
              )
            : null,
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: style.copyWith(color: _contentColor),
        ),
      ),
    );
  }

  // ----- vertical / horizontal: icon + label, no underline -----
  Widget _buildIconTab({required bool vertical}) {
    final double iconSize = vertical ? 24 : 20;
    final double gap = vertical ? PoppaSpacing.s8 : PoppaSpacing.s4;
    final TextStyle style = (selected
            ? PoppaTypography.bodySmBold
            : PoppaTypography.bodySmRegular)
        .copyWith(color: _contentColor);

    final IconData? glyph = selected ? (activeIcon ?? icon) : icon;
    final Widget iconWidget = glyph == null
        ? const SizedBox.shrink()
        : Icon(glyph, size: iconSize, color: _contentColor);

    final Widget iconSlot = notificationLabel != null
        ? _withBadge(iconWidget)
        : iconWidget;

    final Widget label0 = Text(
      label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.center,
      style: style,
    );

    return vertical
        ? Column(
            mainAxisSize: MainAxisSize.min,
            children: [iconSlot, SizedBox(height: gap), label0],
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [iconSlot, SizedBox(width: gap), label0],
          );
  }

  Widget _withBadge(Widget child) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned(
          top: -10,
          left: 13,
          child: Container(
            constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
            padding: const EdgeInsets.all(PoppaSpacing.s4),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: PoppaColors.surfaceMiscellaneousRose, // #ff2056
              borderRadius: BorderRadius.circular(PoppaRadius.rounded),
              border: Border.all(color: PoppaColors.borderMainPrimary, width: 2),
            ),
            child: Text(
              notificationLabel!,
              style: PoppaTypography.bodySmBold
                  .copyWith(color: PoppaColors.textPrimaryInverse),
            ),
          ),
        ),
      ],
    );
  }
}

/// A full tab bar: equal-width items over a 1px bottom divider (Figma "Tab bar").
class PoppaTabBar extends StatelessWidget {
  const PoppaTabBar({super.key, required this.tabs});

  /// The [PoppaTab] items. Each fills an equal share of the width.
  final List<PoppaTab> tabs;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: PoppaColors.borderMainTertiary, // #e5e7eb
            width: 1,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // bottomCenter: horizontally center the tab in its equal-width cell
          // while keeping it anchored to the bottom so the active underline
          // always sits on the divider — even when the bar is given a bounded
          // height (AppBar bottom, fixed Column, etc.).
          for (final tab in tabs)
            Expanded(
              child: Align(alignment: Alignment.bottomCenter, child: tab),
            ),
        ],
      ),
    );
  }
}
