import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../tokens/colors.dart';
import '../../tokens/radius.dart';
import '../../tokens/spacing.dart';
import '../../tokens/typography.dart';

/// Control size (Figma `Size`). Checkbox/Radio ship sm+md; Check-circle and
/// Selection-number also ship lg.
enum PoppaControlSize { sm, md, lg }

const Color _brand = PoppaColors.surfaceBrandSolidDefault; // #ff5900
const Color _unselBorder = PoppaColors.borderStrongQuaternary; // #d4d4d4
const Color _mark = PoppaColors.iconPrimaryInverse; // #fafafa

/// A pixel-exact Poppa checkbox (square + check). Figma set "Check box".
class PoppaCheckbox extends StatelessWidget {
  const PoppaCheckbox({
    super.key,
    required this.selected,
    this.onTap,
    this.size = PoppaControlSize.md,
  });

  final bool selected;
  final VoidCallback? onTap;
  final PoppaControlSize size;

  @override
  Widget build(BuildContext context) {
    final double box = size == PoppaControlSize.sm ? 16 : 20;
    final double mark = size == PoppaControlSize.sm ? 12 : 14;
    return _tappable(
      onTap,
      Container(
        width: box,
        height: box,
        decoration: BoxDecoration(
          color: selected ? _brand : PoppaColors.surfaceMainPrimary,
          borderRadius: BorderRadius.circular(PoppaRadius.r4),
          border: selected ? null : Border.all(color: _unselBorder, width: 1),
        ),
        child: selected
            ? Icon(LucideIcons.check, size: mark, color: _mark)
            : null,
      ),
    );
  }
}

/// A pixel-exact Poppa radio (circle + filled dot). Figma set "Radio".
class PoppaRadio extends StatelessWidget {
  const PoppaRadio({
    super.key,
    required this.selected,
    this.onTap,
    this.size = PoppaControlSize.md,
  });

  final bool selected;
  final VoidCallback? onTap;
  final PoppaControlSize size;

  @override
  Widget build(BuildContext context) {
    final double circle = size == PoppaControlSize.sm ? 16 : 20;
    final double dot = size == PoppaControlSize.sm ? 10 : 12;
    return _tappable(
      onTap,
      Container(
        width: circle,
        height: circle,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: PoppaColors.surfaceMainPrimary,
          shape: BoxShape.circle,
          border: Border.all(
            color: selected ? PoppaColors.borderBrandDefault : _unselBorder,
            width: 1,
          ),
        ),
        child: selected
            ? Container(
                width: dot,
                height: dot,
                decoration: const BoxDecoration(
                  color: _brand,
                  shape: BoxShape.circle,
                ),
              )
            : null,
      ),
    );
  }
}

/// A pixel-exact Poppa circular check. Figma set "Check circle".
class PoppaCheckCircle extends StatelessWidget {
  const PoppaCheckCircle({
    super.key,
    required this.selected,
    this.onTap,
    this.size = PoppaControlSize.md,
  });

  final bool selected;
  final VoidCallback? onTap;
  final PoppaControlSize size;

  @override
  Widget build(BuildContext context) {
    final double circle = switch (size) {
      PoppaControlSize.sm => 16,
      PoppaControlSize.md => 20,
      PoppaControlSize.lg => 24,
    };
    final double mark = switch (size) {
      PoppaControlSize.sm => 12,
      PoppaControlSize.md => 14,
      PoppaControlSize.lg => 16,
    };
    return _tappable(
      onTap,
      Container(
        width: circle,
        height: circle,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? _brand : null,
          shape: BoxShape.circle,
          border: selected ? null : Border.all(color: _unselBorder, width: 1),
        ),
        child: selected
            ? Icon(LucideIcons.check, size: mark, color: _mark)
            : null,
      ),
    );
  }
}

/// A pixel-exact Poppa numbered selection badge (on-image overlay).
/// Figma set "Selection_number".
class PoppaSelectionNumber extends StatelessWidget {
  const PoppaSelectionNumber({
    super.key,
    required this.number,
    required this.selected,
    this.onTap,
    this.size = PoppaControlSize.md,
  });

  final int number;
  final bool selected;
  final VoidCallback? onTap;
  final PoppaControlSize size;

  @override
  Widget build(BuildContext context) {
    final double diameter = switch (size) {
      PoppaControlSize.sm => 16,
      PoppaControlSize.md => 20,
      PoppaControlSize.lg => 24,
    };
    final TextStyle style = size == PoppaControlSize.lg
        ? PoppaTypography.bodyMdBold
        : PoppaTypography.bodySmMedium;
    return _tappable(
      onTap,
      Container(
        width: diameter,
        height: diameter,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? _brand : PoppaColors.surfaceOverlay20pct, // #00000033
          shape: BoxShape.circle,
          border: selected
              ? null
              : Border.all(color: PoppaColors.borderMainPrimary, width: 1),
        ),
        child: Text(
          '$number',
          style: style.copyWith(color: PoppaColors.textPrimaryInverse),
        ),
      ),
    );
  }
}

/// Choice row type (Figma "Choice" set `Type`).
enum PoppaChoiceType { normal, select, error }

/// A pixel-exact Poppa choice row: a bordered card wrapping a [control] + label.
/// Figma set "Choice".
class PoppaChoiceTile extends StatelessWidget {
  const PoppaChoiceTile({
    super.key,
    required this.label,
    required this.control,
    this.type = PoppaChoiceType.normal,
    this.onTap,
  });

  final String label;
  final Widget control;
  final PoppaChoiceType type;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final (Color fill, Color border) = switch (type) {
      PoppaChoiceType.normal => (PoppaColors.surfaceMainPrimary, _unselBorder),
      PoppaChoiceType.select => (
          PoppaColors.surfaceBrandSolidSubtle50, // #fff7f2
          PoppaColors.borderBrandDefault, // #ff5900
        ),
      PoppaChoiceType.error => (
          PoppaColors.surfaceMainPrimary,
          PoppaColors.borderDangerDefault, // #e7000b
        ),
    };

    return _tappable(
      onTap,
      Container(
        padding: const EdgeInsets.all(PoppaSpacing.s16),
        decoration: BoxDecoration(
          color: fill,
          borderRadius: BorderRadius.circular(PoppaRadius.r12),
        ),
        // Border in foregroundDecoration so its 1px stroke is painted *inside*
        // the box (Figma model) instead of inflating the layout height by 2px.
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(PoppaRadius.r12),
          border: Border.all(color: border, width: 1),
        ),
        child: Row(
          children: [
            control,
            const SizedBox(width: PoppaSpacing.s12),
            Expanded(
              child: Text(
                label,
                style: PoppaTypography.bodyMdRegular
                    .copyWith(color: PoppaColors.textPrimaryDefault),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A pixel-exact Poppa options list-item (Figma "Options"): a [control]/[leading]
/// + label row with a bottom hairline, pressed fill, and disabled fade.
class PoppaOptionTile extends StatefulWidget {
  const PoppaOptionTile({
    super.key,
    required this.label,
    this.leading,
    this.trailing,
    this.enabled = true,
    this.onTap,
  });

  final String label;
  final Widget? leading;
  final Widget? trailing;
  final bool enabled;
  final VoidCallback? onTap;

  @override
  State<PoppaOptionTile> createState() => _PoppaOptionTileState();
}

class _PoppaOptionTileState extends State<PoppaOptionTile> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final Widget row = Container(
      padding: const EdgeInsets.symmetric(
        horizontal: PoppaSpacing.s8,
        vertical: PoppaSpacing.s16,
      ),
      decoration: BoxDecoration(
        color: _pressed
            ? PoppaColors.surfaceMainSecondary // #f2f3f5
            : const Color(0x00000000),
        border: const Border(
          bottom: BorderSide(
            color: PoppaColors.borderMainSecondary, // #f2f3f5
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          if (widget.leading != null) ...[
            widget.leading!,
            const SizedBox(width: PoppaSpacing.s12),
          ],
          Expanded(
            child: Text(
              widget.label,
              style: PoppaTypography.bodyMdRegular
                  .copyWith(color: PoppaColors.textPrimaryDefault),
            ),
          ),
          if (widget.trailing != null) widget.trailing!,
        ],
      ),
    );

    final Widget faded =
        widget.enabled ? row : Opacity(opacity: 0.4, child: row);

    if (!widget.enabled) return faded;
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      behavior: HitTestBehavior.opaque,
      child: faded,
    );
  }
}

Widget _tappable(VoidCallback? onTap, Widget child) {
  if (onTap == null) return child;
  return GestureDetector(
    onTap: onTap,
    behavior: HitTestBehavior.opaque,
    child: child,
  );
}
