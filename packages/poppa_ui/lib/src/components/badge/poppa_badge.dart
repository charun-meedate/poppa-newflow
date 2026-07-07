import 'package:flutter/widgets.dart';

import '../../tokens/colors.dart';
import '../../tokens/radius.dart';
import '../../tokens/spacing.dart';
import '../../tokens/typography.dart';

/// Badge intent/color (Figma "Label" component, property `Type`).
enum PoppaBadgeType {
  information,
  brand,
  success,
  warning,
  danger,
  gray,
  mono,
  transparent,
}

/// Badge size (Figma `Size`): md = 28h, sm = 24h.
enum PoppaBadgeSize { md, sm }

/// Badge fill/border style (Figma `Style`).
///
/// `mono` and `transparent` types ship only as [filled] in Figma.
enum PoppaBadgeStyle { filled, stroke, filledAndStroke }

/// A pixel-exact Poppa badge — a hug-content pill with a single centered label.
///
/// Mirrors the Figma "Badge" page (component "Label", fileKey
/// 1aHYp1CNL5AHI154KdRCHf): fully-rounded, no icon/dot/count. Border color (for
/// [stroke]/[filledAndStroke]) equals the type's text color.
class PoppaBadge extends StatelessWidget {
  const PoppaBadge({
    super.key,
    required this.label,
    this.type = PoppaBadgeType.brand,
    this.size = PoppaBadgeSize.md,
    this.style = PoppaBadgeStyle.filled,
  });

  final String label;
  final PoppaBadgeType type;
  final PoppaBadgeSize size;
  final PoppaBadgeStyle style;

  @override
  Widget build(BuildContext context) {
    final _BadgeColors c = _colors[type]!;
    final bool md = size == PoppaBadgeSize.md;
    final double padH = md ? PoppaSpacing.s10 : PoppaSpacing.s8;
    final TextStyle textStyle = md
        ? PoppaTypography.labelMdMedium
        : PoppaTypography.labelSmMedium;

    final bool hasFill = style != PoppaBadgeStyle.stroke;
    final bool hasBorder = style != PoppaBadgeStyle.filled;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: hasFill ? c.fill : null,
        borderRadius: BorderRadius.circular(PoppaRadius.rounded),
        border: hasBorder ? Border.all(color: c.text, width: 1) : null,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: padH,
          vertical: PoppaSpacing.s4,
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: textStyle.copyWith(color: c.text),
        ),
      ),
    );
  }
}

class _BadgeColors {
  const _BadgeColors(this.fill, this.text);
  final Color fill;
  final Color text;
}

const Map<PoppaBadgeType, _BadgeColors> _colors = <PoppaBadgeType, _BadgeColors>{
  PoppaBadgeType.information: _BadgeColors(
    PoppaColors.surfaceInformationSubtle, // #eff6ff
    PoppaColors.textInformationDefault, // #155dfc
  ),
  PoppaBadgeType.brand: _BadgeColors(
    PoppaColors.surfaceBrandSolidSubtle50, // #fff7f2
    PoppaColors.textBrandDefault, // #ff5900
  ),
  PoppaBadgeType.success: _BadgeColors(
    PoppaColors.surfaceSuccessSubtle, // #f0fdf4
    PoppaColors.textSuccessDefault, // #00a63e
  ),
  PoppaBadgeType.warning: _BadgeColors(
    PoppaColors.surfaceWarningSubtle, // #fff7ed
    PoppaColors.textWarningDefault, // #f54900
  ),
  PoppaBadgeType.danger: _BadgeColors(
    PoppaColors.surfaceDangerSubtle, // #fef2f2
    PoppaColors.textDangerDefault, // #e7000b
  ),
  PoppaBadgeType.gray: _BadgeColors(
    PoppaColors.surfaceMainSecondary, // #f2f3f5
    PoppaColors.textPrimaryDefault, // #030712
  ),
  PoppaBadgeType.mono: _BadgeColors(
    PoppaColors.surfaceMainPrimary, // #ffffff
    PoppaColors.textPrimaryDefault, // #030712
  ),
  PoppaBadgeType.transparent: _BadgeColors(
    PoppaColors.surfaceOverlay50pct, // #00000080
    PoppaColors.textPrimaryInverse, // #fafafa
  ),
};
