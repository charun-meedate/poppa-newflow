import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../tokens/colors.dart';
import '../../tokens/radius.dart';
import '../../tokens/spacing.dart';
import '../../tokens/typography.dart';

/// Search bar size (Figma `Size`): md = 48h, sm = 40h.
enum PoppaSearchBarSize { md, sm }

/// Search bar appearance (Figma `Appearance`).
/// [border] = white fill + 1px border; [filled] = grey fill, no border.
enum PoppaSearchBarAppearance { border, filled }

/// A pixel-exact Poppa search bar.
///
/// Mirrors the Figma "Search bar" set (component "Search", fileKey
/// 1aHYp1CNL5AHI154KdRCHf): leading search icon (hidden while disabled/error),
/// a trailing circular clear button (while typing or in error), and an optional
/// error message below. State is derived from focus/value/enabled/errorText.
class PoppaSearchBar extends StatefulWidget {
  const PoppaSearchBar({
    super.key,
    this.controller,
    this.focusNode,
    this.size = PoppaSearchBarSize.md,
    this.appearance = PoppaSearchBarAppearance.border,
    this.placeholder = 'Search',
    this.errorText,
    this.enabled = true,
    this.onChanged,
    this.onSubmitted,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final PoppaSearchBarSize size;
  final PoppaSearchBarAppearance appearance;
  final String placeholder;
  final String? errorText;
  final bool enabled;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  State<PoppaSearchBar> createState() => _PoppaSearchBarState();
}

class _PoppaSearchBarState extends State<PoppaSearchBar> {
  late final TextEditingController _controller =
      widget.controller ?? TextEditingController();
  late final FocusNode _focusNode = widget.focusNode ?? FocusNode();

  bool get _ownsController => widget.controller == null;
  bool get _ownsFocusNode => widget.focusNode == null;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onChange);
    _focusNode.addListener(_onChange);
  }

  void _onChange() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _controller.removeListener(_onChange);
    _focusNode.removeListener(_onChange);
    if (_ownsController) _controller.dispose();
    if (_ownsFocusNode) _focusNode.dispose();
    super.dispose();
  }

  bool get _hasError => widget.errorText != null;
  bool get _enabled => widget.enabled;
  bool get _showSearchIcon => _enabled && !_hasError;
  bool get _showClear =>
      _enabled &&
      _controller.text.isNotEmpty &&
      (_focusNode.hasFocus || _hasError);

  @override
  Widget build(BuildContext context) {
    final bool md = widget.size == PoppaSearchBarSize.md;
    final double height = md ? 48 : 40;
    final double padH = md ? PoppaSpacing.s16 : PoppaSpacing.s12;
    final bool filled = widget.appearance == PoppaSearchBarAppearance.filled;

    final Color fill = !_enabled
        ? PoppaColors.surfaceMainDisabled // #f5f5f5
        : filled
            ? PoppaColors.surfaceMainSecondary // #f2f3f5
            : PoppaColors.surfaceMainPrimary; // #ffffff

    final BoxBorder? border = _resolveBorder(filled);

    final Color hintColor = !_enabled
        ? PoppaColors.textDisabledDefault // #d4d4d4
        : filled
            ? PoppaColors.textTertiaryDefault // #99a1af
            : PoppaColors.textQuaternaryDefault; // #d1d5dc
    final Color valueColor = _enabled
        ? PoppaColors.textPrimaryDefault
        : PoppaColors.textDisabledDefault;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: height,
          padding: EdgeInsets.symmetric(horizontal: padH),
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(PoppaRadius.r12),
            border: border,
          ),
          child: Row(
            children: [
              if (_showSearchIcon) ...[
                const Icon(
                  LucideIcons.search,
                  size: 18,
                  color: PoppaColors.iconSecondaryDefault, // #6a7282
                ),
                const SizedBox(width: PoppaSpacing.s8),
              ],
              Expanded(
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  enabled: _enabled,
                  onChanged: widget.onChanged,
                  onSubmitted: widget.onSubmitted,
                  cursorColor: PoppaColors.textPrimaryDefault,
                  cursorWidth: 1,
                  style: PoppaTypography.bodyMdRegular
                      .copyWith(color: valueColor),
                  decoration: InputDecoration.collapsed(
                    hintText: widget.placeholder,
                    hintStyle: PoppaTypography.bodyMdRegular
                        .copyWith(color: hintColor),
                  ).copyWith(filled: false),
                ),
              ),
              if (_showClear) ...[
                const SizedBox(width: PoppaSpacing.s8),
                _ClearButton(onTap: () {
                  _controller.clear();
                  widget.onChanged?.call('');
                }),
              ],
            ],
          ),
        ),
        if (_hasError) ...[
          const SizedBox(height: PoppaSpacing.s4),
          Text(
            widget.errorText!,
            style: PoppaTypography.bodySmRegular
                .copyWith(color: PoppaColors.textDangerDefault),
          ),
        ],
      ],
    );
  }

  BoxBorder? _resolveBorder(bool filled) {
    if (!_enabled) return null; // disabled: no border
    if (_hasError) {
      return Border.all(color: PoppaColors.borderDangerDefault, width: 1);
    }
    if (filled) return null; // filled appearance: no border
    final Color color = _focusNode.hasFocus
        ? PoppaColors.borderStrongSecondary // #404040
        : PoppaColors.borderStrongQuaternary; // #d4d4d4
    return Border.all(color: color, width: 1);
  }
}

class _ClearButton extends StatelessWidget {
  const _ClearButton({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 16,
        height: 16,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: PoppaColors.surfaceOverlay50pct, // #00000080
          borderRadius: BorderRadius.circular(PoppaRadius.rounded),
        ),
        child: const Icon(
          LucideIcons.x,
          size: 12,
          color: PoppaColors.iconPrimaryInverse, // #fafafa
        ),
      ),
    );
  }
}
