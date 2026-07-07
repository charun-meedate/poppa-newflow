import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../tokens/colors.dart';
import '../../tokens/radius.dart';
import '../../tokens/spacing.dart';
import '../../tokens/typography.dart';

/// A pixel-exact Poppa text field.
///
/// Mirrors the Figma "Input" text-field set (fileKey 1aHYp1CNL5AHI154KdRCHf,
/// component set 193:228): single size, field box 48h / padH16 / padV14 /
/// radius12 / 1px border. State (default/focused/typing/filled/disabled/error)
/// is derived from focus, value, [enabled] and [errorText] — not a manual prop.
///
/// Anatomy (vertical, gap spacing/6):
///   [optional heading label + required `*`]  → field box  → [optional error]
class PoppaInput extends StatefulWidget {
  const PoppaInput({
    super.key,
    this.controller,
    this.focusNode,
    this.label,
    this.required = false,
    this.placeholder,
    this.errorText,
    this.enabled = true,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;

  /// Heading shown above the field. Null hides the heading row.
  final String? label;

  /// Adds a danger-colored `*` after the label.
  final bool required;

  /// Placeholder shown while empty.
  final String? placeholder;

  /// When non-null, switches the field to the error treatment and shows this
  /// message below the field.
  final String? errorText;

  final bool enabled;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  State<PoppaInput> createState() => _PoppaInputState();
}

class _PoppaInputState extends State<PoppaInput> {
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
  bool get _showClear =>
      widget.enabled && _focusNode.hasFocus && _controller.text.isNotEmpty;

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(PoppaRadius.r12),
        borderSide: BorderSide(color: color, width: 1),
      );

  @override
  Widget build(BuildContext context) {
    final Color enabledBorderColor = _hasError
        ? PoppaColors.borderDangerDefault // #e7000b
        : PoppaColors.borderStrongQuaternary; // #d4d4d4
    final Color focusedBorderColor = _hasError
        ? PoppaColors.borderDangerDefault
        : PoppaColors.borderStrongSecondary; // #404040

    final Color textColor = widget.enabled
        ? PoppaColors.textPrimaryDefault
        : PoppaColors.textDisabledDefault;
    final Color hintColor = widget.enabled
        ? PoppaColors.textTertiaryDefault // #99a1af
        : PoppaColors.textDisabledDefault;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          Padding(
            padding: const EdgeInsets.only(left: PoppaSpacing.s4),
            child: Text.rich(
              TextSpan(
                text: widget.label,
                style: PoppaTypography.bodyMdRegular
                    .copyWith(color: PoppaColors.textPrimaryDefault),
                children: widget.required
                    ? [
                        const TextSpan(text: ' '),
                        TextSpan(
                          text: '*',
                          style: PoppaTypography.bodyMdRegular
                              .copyWith(color: PoppaColors.textDangerDefault),
                        ),
                      ]
                    : null,
              ),
            ),
          ),
          const SizedBox(height: PoppaSpacing.s6),
        ],
        TextField(
          controller: _controller,
          focusNode: _focusNode,
          enabled: widget.enabled,
          obscureText: widget.obscureText,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          onChanged: widget.onChanged,
          onSubmitted: widget.onSubmitted,
          cursorColor: PoppaColors.textPrimaryDefault,
          cursorWidth: 1,
          style: PoppaTypography.bodyMdRegular.copyWith(color: textColor),
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: widget.enabled
                ? PoppaColors.surfaceMainPrimary // #ffffff
                : PoppaColors.surfaceMainDisabled, // #f5f5f5
            hintText: widget.placeholder,
            hintStyle:
                PoppaTypography.bodyMdRegular.copyWith(color: hintColor),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: PoppaSpacing.s16,
              vertical: PoppaSpacing.s14,
            ),
            enabledBorder: _border(enabledBorderColor),
            focusedBorder: _border(focusedBorderColor),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(PoppaRadius.r12),
              borderSide: BorderSide.none,
            ),
            suffixIcon: _showClear ? _buildClearButton() : null,
            suffixIconConstraints: const BoxConstraints(
              minWidth: 16 + PoppaSpacing.s16 + PoppaSpacing.s16,
              minHeight: 16,
            ),
          ),
        ),
        if (_hasError) ...[
          const SizedBox(height: PoppaSpacing.s6),
          Padding(
            padding: const EdgeInsets.only(left: PoppaSpacing.s4),
            child: Text(
              widget.errorText!,
              style: PoppaTypography.bodyMdRegular
                  .copyWith(color: PoppaColors.textDangerDefault),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildClearButton() {
    return Padding(
      padding: const EdgeInsets.only(right: PoppaSpacing.s16),
      child: GestureDetector(
        onTap: () {
          _controller.clear();
          widget.onChanged?.call('');
        },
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
      ),
    );
  }
}
