import 'package:flutter/widgets.dart';

import '../../tokens/colors.dart';
import '../../tokens/radius.dart';
import '../../tokens/spacing.dart';
import '../../tokens/typography.dart';

/// Tag color family (Figma "Tag-Brand" vs "Tag-Black"). Differs only in the
/// selected fill color.
enum PoppaTagFamily { brand, black }

/// Tag size (Figma `Size`): medium = 32h, small = 28h.
enum PoppaTagSize { medium, small }

/// A pixel-exact Poppa tag (chip).
///
/// Mirrors the Figma "Tag" page (fileKey 1aHYp1CNL5AHI154KdRCHf): a stadium
/// pill, optional 16px leading icon, no close button. Unselected = white with a
/// 1px #d4d4d4 outline; selected = filled (brand #ff5900 / black #0a0a0a) with
/// inverse text/icon and no border. Label weight is Regular.
class PoppaTag extends StatelessWidget {
  const PoppaTag({
    super.key,
    required this.label,
    this.family = PoppaTagFamily.brand,
    this.size = PoppaTagSize.medium,
    this.selected = false,
    this.icon,
    this.onTap,
  });

  final String label;
  final PoppaTagFamily family;
  final PoppaTagSize size;
  final bool selected;

  /// Optional leading icon, rendered in a fixed 16x16 box.
  final IconData? icon;

  final VoidCallback? onTap;

  Color get _fill {
    if (!selected) return PoppaColors.surfaceMainPrimary; // #ffffff
    return family == PoppaTagFamily.brand
        ? PoppaColors.surfaceBrandSolidDefault // #ff5900
        : PoppaColors.surfaceStrongPrimary; // #0a0a0a
  }

  Color get _content => selected
      ? PoppaColors.textPrimaryInverse // #fafafa
      : PoppaColors.textPrimaryDefault; // #030712

  @override
  Widget build(BuildContext context) {
    final bool medium = size == PoppaTagSize.medium;
    final double padH = medium ? PoppaSpacing.s12 : PoppaSpacing.s10;
    final TextStyle textStyle = medium
        ? PoppaTypography.labelMdRegular
        : PoppaTypography.labelSmRegular;

    final Widget chip = DecoratedBox(
      decoration: BoxDecoration(
        color: _fill,
        borderRadius: BorderRadius.circular(PoppaRadius.rounded),
        border: selected
            ? null
            : Border.all(
                color: PoppaColors.borderStrongQuaternary, // #d4d4d4
                width: 1,
              ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: padH,
          vertical: PoppaSpacing.s6,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              SizedBox(
                width: 16,
                height: 16,
                child: Icon(icon, size: 16, color: _content),
              ),
              const SizedBox(width: PoppaSpacing.s4),
            ],
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textStyle.copyWith(color: _content),
            ),
          ],
        ),
      ),
    );

    if (onTap == null) return chip;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(onTap: onTap, child: chip),
    );
  }
}
