import 'package:flutter/widgets.dart';

import '../../tokens/colors.dart';
import '../../tokens/radius.dart';
import '../../tokens/spacing.dart';
import '../../tokens/typography.dart';

/// Toast intent (Figma `Type`). "neutral" is [mono].
enum PoppaToastType { brand, danger, success, mono }

/// Toast fill/border style (Figma `Style`).
enum PoppaToastStyle { filled, filledAndStroke }

/// Toast theme (Figma `Theme`). Dark ships for [PoppaToastType.mono] only.
enum PoppaToastTheme { light, dark }

/// A pixel-exact Poppa toast — a compact, fully-rounded pill with an optional
/// leading icon and a single-line label.
///
/// Mirrors the Figma "Toast" page (fileKey 1aHYp1CNL5AHI154KdRCHf): no title,
/// description, action, or close button. Horizontal padding is 12 with an icon,
/// 16 without; `filledAndStroke` adds a 1px intent-colored border.
class PoppaToast extends StatelessWidget {
  const PoppaToast({
    super.key,
    required this.label,
    this.type = PoppaToastType.mono,
    this.style = PoppaToastStyle.filled,
    this.theme = PoppaToastTheme.light,
    this.icon,
  });

  final String label;
  final PoppaToastType type;
  final PoppaToastStyle style;
  final PoppaToastTheme theme;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final _ToastColors c = _resolve();
    final bool hasIcon = icon != null;
    final double padH = hasIcon ? PoppaSpacing.s12 : PoppaSpacing.s16;
    final bool hasBorder = style == PoppaToastStyle.filledAndStroke;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: c.fill,
        borderRadius: BorderRadius.circular(PoppaRadius.rounded),
        border: hasBorder ? Border.all(color: c.border, width: 1) : null,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: padH,
          vertical: PoppaSpacing.s8,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (hasIcon) ...[
              Icon(icon, size: 18, color: c.content),
              const SizedBox(width: PoppaSpacing.s8),
            ],
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: PoppaTypography.labelMdMedium.copyWith(color: c.content),
            ),
          ],
        ),
      ),
    );
  }

  _ToastColors _resolve() {
    switch (type) {
      case PoppaToastType.brand:
        return const _ToastColors(
          fill: PoppaColors.surfaceBrandSolidSubtle50, // #fff7f2
          content: PoppaColors.textBrandDefault, // #ff5900
          border: PoppaColors.borderBrandDefault, // #ff5900
        );
      case PoppaToastType.danger:
        return const _ToastColors(
          fill: PoppaColors.surfaceDangerSubtle, // #fef2f2
          content: PoppaColors.textDangerDefault, // #e7000b
          border: PoppaColors.borderDangerDefault, // #e7000b
        );
      case PoppaToastType.success:
        return const _ToastColors(
          fill: PoppaColors.surfaceSuccessSubtle, // #f0fdf4
          content: PoppaColors.textSuccessDefault, // #00a63e
          border: PoppaColors.borderSuccessDefault, // #00a63e
        );
      case PoppaToastType.mono:
        if (theme == PoppaToastTheme.dark) {
          return const _ToastColors(
            fill: PoppaColors.surfaceStrongPrimary, // #0a0a0a
            content: PoppaColors.textPrimaryInverse, // #fafafa
            border: PoppaColors.borderMainPrimary, // #ffffff
          );
        }
        return const _ToastColors(
          fill: PoppaColors.surfaceMainPrimary, // #ffffff
          content: PoppaColors.textPrimaryDefault, // #030712
          border: PoppaColors.borderStrongPrimary, // #171717
        );
    }
  }
}

class _ToastColors {
  const _ToastColors({
    required this.fill,
    required this.content,
    required this.border,
  });
  final Color fill;
  final Color content;
  final Color border;
}
