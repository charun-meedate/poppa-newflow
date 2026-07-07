import 'package:flutter/material.dart';

import '../../tokens/colors.dart';
import '../../tokens/radius.dart';
import '../../tokens/spacing.dart';
import '../../tokens/typography.dart';

/// Button intent — one Figma component set each.
///
/// Mirrors the Figma "Button" page (fileKey 1aHYp1CNL5AHI154KdRCHf): 8 core
/// component sets. Figma defines only Default + Disabled states (plus Primary's
/// Notification & Disabled-Dark); there is no hover/pressed/focus/loading.
enum PoppaButtonType {
  primary,
  secondary,
  ghostBrand,
  ghost,
  danger,
  outlineBrand,
  outlineBlack,
  outlineWhite,
}

/// Button size tier. Heights are fixed per Figma.
enum PoppaButtonSize {
  large, // h54
  medium, // h48
  small, // h36
  extraSmall, // h28
}

/// A pixel-exact Poppa button.
///
/// Default ctor = text button (with optional [leadingIcon]).
/// [PoppaButton.icon] = icon-only (fixed square).
class PoppaButton extends StatelessWidget {
  const PoppaButton({
    super.key,
    required this.label,
    this.type = PoppaButtonType.primary,
    this.size = PoppaButtonSize.large,
    this.leadingIcon,
    this.onPressed,
    this.enabled = true,
    this.notificationLabel,
    this.disabledDark = false,
    this.fullWidth = false,
  })  : icon = null,
        _iconOnly = false;

  /// Icon-only button (square, centered glyph).
  const PoppaButton.icon({
    super.key,
    required IconData this.icon,
    this.type = PoppaButtonType.primary,
    this.size = PoppaButtonSize.large,
    this.onPressed,
    this.enabled = true,
    this.disabledDark = false,
  })  : label = '',
        leadingIcon = null,
        notificationLabel = null,
        fullWidth = false,
        _iconOnly = true;

  final String label;
  final PoppaButtonType type;
  final PoppaButtonSize size;
  final IconData? leadingIcon;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool enabled;

  /// Primary-only: shows a rose notification badge (Figma "Notification").
  final String? notificationLabel;

  /// Primary-only: the dark-surface disabled treatment (Figma "Disabled-Dark").
  final bool disabledDark;

  /// Stretch to fill the available width (e.g. buttons inside a Modal's
  /// equal-flex row). Figma has no full-width variant; this is a layout knob.
  final bool fullWidth;

  final bool _iconOnly;

  bool get _disabled => !enabled;

  @override
  Widget build(BuildContext context) {
    final _SizeSpec s = _sizeSpecs[size]!;
    final _ButtonColors c = _resolveColors();

    final Widget content;
    if (_iconOnly) {
      content = SizedBox(
        width: s.square,
        height: s.square,
        child: Center(child: Icon(icon, size: s.iconSize, color: c.foreground)),
      );
    } else {
      content = SizedBox(
        height: s.height,
        width: fullWidth ? double.infinity : null,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: s.padH),
          child: Row(
            mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (leadingIcon != null) ...[
                Icon(leadingIcon, size: s.iconSize, color: c.foreground),
                SizedBox(width: s.gap),
              ],
              Text(
                label,
                style: s.textStyle.copyWith(color: c.foreground),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      );
    }

    Widget button = DecoratedBox(
      decoration: BoxDecoration(
        color: c.fill,
        borderRadius: BorderRadius.circular(PoppaRadius.r12),
        border: c.borderColor == null
            ? null
            : Border.all(color: c.borderColor!, width: c.borderWidth),
      ),
      child: content,
    );

    if (notificationLabel != null) {
      button = _withNotificationBadge(button, notificationLabel!);
    }

    return Semantics(
      button: true,
      enabled: !_disabled,
      label: _iconOnly ? null : label,
      child: MouseRegion(
        cursor: _disabled
            ? SystemMouseCursors.forbidden
            : SystemMouseCursors.click,
        child: GestureDetector(
          onTap: _disabled ? null : onPressed,
          child: button,
        ),
      ),
    );
  }

  Widget _withNotificationBadge(Widget button, String text) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        button,
        Positioned(
          top: -6,
          right: -6,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: PoppaSpacing.s6),
            constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: PoppaColors.surfaceMiscellaneousRose,
              borderRadius: BorderRadius.circular(PoppaRadius.rounded),
              border: Border.all(
                color: PoppaColors.borderMainPrimary,
                width: PoppaBorderWidthLocal.badgeRing,
              ),
            ),
            child: Text(
              text,
              style: PoppaTypography.buttonSm
                  .copyWith(color: PoppaColors.textPrimaryInverse),
            ),
          ),
        ),
      ],
    );
  }

  _ButtonColors _resolveColors() {
    if (_disabled) {
      if (type == PoppaButtonType.primary && disabledDark) {
        return const _ButtonColors(
          fill: PoppaColors.surfaceStrongSecondary,
          foreground: PoppaColors.textDisabledInverse,
        );
      }
      switch (type) {
        case PoppaButtonType.ghostBrand:
          // Ghost-Brand has NO border in any state — transparent fill, faded text.
          return const _ButtonColors(
            fill: null,
            foreground: PoppaColors.textDisabledDefault,
          );
        case PoppaButtonType.outlineBrand:
        case PoppaButtonType.outlineBlack:
          return const _ButtonColors(
            fill: null,
            foreground: PoppaColors.textDisabledDefault,
            borderColor: PoppaColors.textDisabledDefault,
            borderWidth: 1,
          );
        case PoppaButtonType.outlineWhite:
          return const _ButtonColors(
            fill: null,
            foreground: PoppaColors.textDisabledInverse,
            borderColor: PoppaColors.textDisabledInverse,
            borderWidth: 1,
          );
        case PoppaButtonType.primary:
        case PoppaButtonType.secondary:
        case PoppaButtonType.ghost:
        case PoppaButtonType.danger:
          return const _ButtonColors(
            fill: PoppaColors.surfaceMainDisabled,
            foreground: PoppaColors.textDisabledDefault,
          );
      }
    }

    switch (type) {
      case PoppaButtonType.primary:
        return const _ButtonColors(
          fill: PoppaColors.surfaceBrandSolidDefault,
          foreground: PoppaColors.textPrimaryInverse,
        );
      case PoppaButtonType.secondary:
        return const _ButtonColors(
          fill: PoppaColors.surfaceMainSecondary,
          foreground: PoppaColors.textPrimaryDefault,
        );
      case PoppaButtonType.ghostBrand:
        return const _ButtonColors(
          fill: null,
          foreground: PoppaColors.textBrandDefault,
        );
      case PoppaButtonType.ghost:
        return const _ButtonColors(
          fill: PoppaColors.surfaceMainPrimary,
          foreground: PoppaColors.textPrimaryDefault,
        );
      case PoppaButtonType.danger:
        return const _ButtonColors(
          fill: PoppaColors.surfaceDangerDefault,
          foreground: PoppaColors.textPrimaryInverse,
        );
      case PoppaButtonType.outlineBrand:
        return const _ButtonColors(
          fill: null,
          foreground: PoppaColors.textBrandDefault,
          borderColor: PoppaColors.borderBrandDefault,
          borderWidth: 1,
        );
      case PoppaButtonType.outlineBlack:
        return const _ButtonColors(
          fill: null,
          foreground: PoppaColors.textPrimaryDefault,
          borderColor: PoppaColors.borderStrongPrimary,
          borderWidth: 1,
        );
      case PoppaButtonType.outlineWhite:
        return const _ButtonColors(
          fill: null,
          foreground: PoppaColors.textPrimaryInverse,
          borderColor: PoppaColors.borderMainPrimary,
          borderWidth: 1,
        );
    }
  }
}

class _ButtonColors {
  const _ButtonColors({
    required this.fill,
    required this.foreground,
    this.borderColor,
    this.borderWidth = 0,
  });

  final Color? fill;
  final Color foreground;
  final Color? borderColor;
  final double borderWidth;
}

class _SizeSpec {
  const _SizeSpec({
    required this.height,
    required this.square,
    required this.padH,
    required this.gap,
    required this.iconSize,
    required this.textStyle,
  });

  final double height;
  final double square; // icon-only fixed size
  final double padH;
  final double gap;
  final double iconSize;
  final TextStyle textStyle;
}

const Map<PoppaButtonSize, _SizeSpec> _sizeSpecs = <PoppaButtonSize, _SizeSpec>{
  PoppaButtonSize.large: _SizeSpec(
    height: 54,
    square: 56,
    padH: PoppaSpacing.s20,
    gap: PoppaSpacing.s6,
    iconSize: 18,
    textStyle: PoppaTypography.buttonLg,
  ),
  PoppaButtonSize.medium: _SizeSpec(
    height: 48,
    square: 48,
    padH: PoppaSpacing.s16,
    gap: PoppaSpacing.s6,
    iconSize: 16,
    textStyle: PoppaTypography.buttonMd,
  ),
  PoppaButtonSize.small: _SizeSpec(
    height: 36,
    square: 36,
    padH: PoppaSpacing.s12,
    gap: PoppaSpacing.s4,
    iconSize: 14,
    textStyle: PoppaTypography.buttonMd,
  ),
  PoppaButtonSize.extraSmall: _SizeSpec(
    height: 28,
    square: 28,
    padH: PoppaSpacing.s10,
    gap: PoppaSpacing.s4,
    iconSize: 12,
    textStyle: PoppaTypography.buttonSm,
  ),
};

/// Local literals used by the button that are not part of the public token API.
abstract final class PoppaBorderWidthLocal {
  static const double badgeRing = 2;
}
