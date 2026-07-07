import 'package:flutter/widgets.dart';

import '../../tokens/colors.dart';
import '../../tokens/spacing.dart';
import '../../tokens/typography.dart';

/// One destination in a [PoppaNavBar].
class PoppaNavBarItem {
  const PoppaNavBarItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });

  /// Outline glyph (inactive).
  final IconData icon;

  /// Filled glyph (active).
  final IconData activeIcon;

  final String label;
}

/// A pixel-exact Poppa bottom navigation bar.
///
/// Mirrors the Figma "Navigation bar" set (fileKey 1aHYp1CNL5AHI154KdRCHf):
/// white bar with a 1px top divider, equal-width tabs. Selection swaps the icon
/// outline→filled and the icon+label color grey→brand with a bold label. No
/// pill, underline, or shadow.
class PoppaNavBar extends StatelessWidget {
  const PoppaNavBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onChanged,
    this.bottomInset = 40,
  });

  final List<PoppaNavBarItem> items;
  final int currentIndex;
  final ValueChanged<int> onChanged;

  /// Bottom safe-area / home-indicator reservation (Figma uses 40). On real
  /// devices pass `MediaQuery.viewPaddingOf(context).bottom`.
  final double bottomInset;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: PoppaColors.surfaceMainPrimary, // #ffffff
        border: Border(
          top: BorderSide(
            color: PoppaColors.borderMainTertiary, // #e5e7eb
            width: 1,
          ),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: Row(
          children: [
            for (int i = 0; i < items.length; i++)
              Expanded(
                child: _NavItem(
                  item: items[i],
                  selected: i == currentIndex,
                  onTap: () => onChanged(i),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final PoppaNavBarItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color color = selected
        ? PoppaColors.iconBrandDefault // #ff5900
        : PoppaColors.iconSecondaryDefault; // #6a7282
    final TextStyle labelStyle = (selected
            ? PoppaTypography.bodyXsBold
            : PoppaTypography.bodyXsRegular)
        .copyWith(
      color: selected
          ? PoppaColors.textBrandDefault
          : PoppaColors.textSecondaryDefault,
    );

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.only(
          top: PoppaSpacing.s10,
          bottom: PoppaSpacing.s2,
          left: PoppaSpacing.s4,
          right: PoppaSpacing.s4,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(selected ? item.activeIcon : item.icon, size: 20, color: color),
            const SizedBox(height: PoppaSpacing.s4),
            Text(
              item.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: labelStyle,
            ),
          ],
        ),
      ),
    );
  }
}
