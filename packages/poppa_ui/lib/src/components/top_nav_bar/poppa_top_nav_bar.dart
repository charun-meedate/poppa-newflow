import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../tokens/colors.dart';
import '../../tokens/radius.dart';
import '../../tokens/spacing.dart';
import '../../tokens/typography.dart';

/// Top nav bar appearance (Figma `Appearance`: Light / Dark).
enum PoppaTopNavAppearance { light, dark }

/// Title alignment (Figma `Heading alignment`: Center / Left).
enum PoppaTopNavAlignment { center, left }

/// A pixel-exact Poppa top navigation bar (app bar).
///
/// Mirrors the Figma "Top navigation bar - new" set (fileKey
/// 1aHYp1CNL5AHI154KdRCHf): 72px tall, transparent, 16px padding, 40px circle
/// leading/trailing buttons. Supports Single / Detail (subtitle) / Dropdown
/// (chevron) heading types and Center/Left alignment, Light/Dark. The status
/// bar inset is the caller's responsibility (wrap in SafeArea).
class PoppaTopNavBar extends StatelessWidget {
  const PoppaTopNavBar({
    super.key,
    this.title,
    this.subtitle,
    this.alignment = PoppaTopNavAlignment.center,
    this.appearance = PoppaTopNavAppearance.light,
    this.isDropdown = false,
    this.leadingIcon = LucideIcons.arrowLeft,
    this.onLeading,
    this.trailingIcon = LucideIcons.x,
    this.onTrailing,
  });

  final String? title;
  final String? subtitle;
  final PoppaTopNavAlignment alignment;
  final PoppaTopNavAppearance appearance;

  /// Adds a chevron-down after the title (Heading type = Dropdown).
  final bool isDropdown;

  /// Leading circle button glyph; null hides the leading button.
  final IconData? leadingIcon;
  final VoidCallback? onLeading;

  /// Trailing circle button glyph; null hides the trailing button.
  final IconData? trailingIcon;
  final VoidCallback? onTrailing;

  bool get _dark => appearance == PoppaTopNavAppearance.dark;
  Color get _titleColor =>
      _dark ? PoppaColors.textPrimaryInverse : PoppaColors.textPrimaryDefault;
  Color get _circleFill => _dark
      ? PoppaColors.surfaceStrongSecondary // #262626
      : PoppaColors.surfaceMainSecondary; // #f2f3f5
  Color get _iconColor =>
      _dark ? PoppaColors.iconPrimaryInverse : PoppaColors.iconPrimaryDefault;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 72,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: PoppaSpacing.s16),
        child: alignment == PoppaTopNavAlignment.left
            ? _leftLayout()
            : _centerLayout(),
      ),
    );
  }

  Widget _centerLayout() {
    return Row(
      children: [
        _circle(leadingIcon, onLeading),
        Expanded(child: Center(child: _titleBlock(center: true))),
        _circle(trailingIcon, onTrailing),
      ],
    );
  }

  Widget _leftLayout() {
    return Row(
      children: [
        _circle(leadingIcon, onLeading),
        const SizedBox(width: PoppaSpacing.s16),
        Expanded(child: _titleBlock(center: false)),
        _circle(trailingIcon, onTrailing),
      ],
    );
  }

  Widget _titleBlock({required bool center}) {
    if (title == null) return const SizedBox.shrink();
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment:
          center ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment:
              center ? MainAxisAlignment.center : MainAxisAlignment.start,
          children: [
            Flexible(
              child: Text(
                title!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: center ? TextAlign.center : TextAlign.start,
                style: PoppaTypography.headingH4.copyWith(color: _titleColor),
              ),
            ),
            if (isDropdown) ...[
              const SizedBox(width: PoppaSpacing.s4),
              Icon(LucideIcons.chevronDown, size: 16, color: _titleColor),
            ],
          ],
        ),
        if (subtitle != null) ...[
          const SizedBox(height: PoppaSpacing.s2),
          Text(
            subtitle!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: center ? TextAlign.center : TextAlign.start,
            style: PoppaTypography.bodyMdRegular
                .copyWith(color: PoppaColors.textTertiaryDefault), // #99a1af
          ),
        ],
      ],
    );
  }

  Widget _circle(IconData? glyph, VoidCallback? onTap) {
    if (glyph == null) return const SizedBox(width: 40, height: 40);
    final Widget button = Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: _circleFill,
        borderRadius: BorderRadius.circular(PoppaRadius.rounded),
      ),
      child: Icon(glyph, size: 20, color: _iconColor),
    );
    if (onTap == null) return button;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: button,
    );
  }
}
