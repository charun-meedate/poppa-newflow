import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../tokens/colors.dart';
import '../../tokens/radius.dart';
import '../../tokens/spacing.dart';
import '../../tokens/typography.dart';
import '../button/poppa_button.dart';

/// Modal layout (Figma `Type`).
/// [action] = two equal buttons (Secondary + Primary), no close.
/// [information] = a single full-width Primary button, optional close (×).
enum PoppaModalType { action, information }

/// A pixel-exact Poppa modal/dialog.
///
/// Mirrors the Figma "Modal" set (fileKey 1aHYp1CNL5AHI154KdRCHf): 326px wide,
/// radius/24, padding (16,24,16,16), 32px gap to the button area; optional
/// 64x64 icon slot, centered Heading/h4 title + Body/md/regular description.
/// Present it with [showPoppaModal] for the 30%-black scrim.
class PoppaModal extends StatelessWidget {
  const PoppaModal({
    super.key,
    required this.title,
    this.description,
    this.icon,
    this.type = PoppaModalType.action,
    this.primaryLabel = 'ตกลง',
    this.onPrimary,
    this.secondaryLabel = 'ยกเลิก',
    this.onSecondary,
    this.showClose = false,
    this.onClose,
  });

  final String title;
  final String? description;

  /// Optional 64x64 illustration/logo shown above the title.
  final Widget? icon;

  final PoppaModalType type;
  final String primaryLabel;
  final VoidCallback? onPrimary;
  final String secondaryLabel;
  final VoidCallback? onSecondary;

  /// Information layout only: show the top-right × button.
  final bool showClose;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final Widget panel = Container(
      width: 326,
      decoration: BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        borderRadius: BorderRadius.circular(PoppaRadius.r24),
      ),
      padding: const EdgeInsets.fromLTRB(
        PoppaSpacing.s16,
        PoppaSpacing.s24,
        PoppaSpacing.s16,
        PoppaSpacing.s16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildContent(),
          const SizedBox(height: PoppaSpacing.s32),
          _buildButtons(),
        ],
      ),
    );

    final bool showX =
        type == PoppaModalType.information && showClose && onClose != null;
    if (!showX) return panel;

    return Stack(
      children: [
        panel,
        Positioned(
          top: PoppaSpacing.s16,
          right: PoppaSpacing.s16,
          child: GestureDetector(
            onTap: onClose,
            behavior: HitTestBehavior.opaque,
            child: const Icon(
              LucideIcons.x,
              size: 20,
              color: PoppaColors.iconPrimaryDefault,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (icon != null) ...[
          SizedBox(width: 64, height: 64, child: icon),
          const SizedBox(height: PoppaSpacing.s16),
        ],
        Text(
          title,
          textAlign: TextAlign.center,
          style: PoppaTypography.headingH4
              .copyWith(color: PoppaColors.textPrimaryDefault),
        ),
        if (description != null) ...[
          const SizedBox(height: PoppaSpacing.s8),
          Text(
            description!,
            textAlign: TextAlign.center,
            style: PoppaTypography.bodyMdRegular
                .copyWith(color: PoppaColors.textSecondaryDefault),
          ),
        ],
      ],
    );
  }

  Widget _buildButtons() {
    if (type == PoppaModalType.information) {
      return PoppaButton(
        label: primaryLabel,
        size: PoppaButtonSize.medium,
        fullWidth: true,
        onPressed: onPrimary,
      );
    }
    return Row(
      children: [
        Expanded(
          child: PoppaButton(
            label: secondaryLabel,
            type: PoppaButtonType.secondary,
            size: PoppaButtonSize.medium,
            fullWidth: true,
            onPressed: onSecondary,
          ),
        ),
        const SizedBox(width: PoppaSpacing.s12),
        Expanded(
          child: PoppaButton(
            label: primaryLabel,
            size: PoppaButtonSize.medium,
            fullWidth: true,
            onPressed: onPrimary,
          ),
        ),
      ],
    );
  }
}

/// Presents [PoppaModal] centered over the Figma 30%-black scrim.
Future<T?> showPoppaModal<T>({
  required BuildContext context,
  required String title,
  String? description,
  Widget? icon,
  PoppaModalType type = PoppaModalType.action,
  String primaryLabel = 'ตกลง',
  String secondaryLabel = 'ยกเลิก',
  bool showClose = false,
  T? Function()? onPrimaryResult,
}) {
  return showDialog<T>(
    context: context,
    barrierColor: PoppaColors.surfaceOverlay30pct, // #0000004d
    builder: (dialogContext) {
      return Center(
        child: PoppaModal(
          title: title,
          description: description,
          icon: icon,
          type: type,
          primaryLabel: primaryLabel,
          secondaryLabel: secondaryLabel,
          showClose: showClose,
          onPrimary: () =>
              Navigator.of(dialogContext).pop(onPrimaryResult?.call()),
          onSecondary: () => Navigator.of(dialogContext).pop(),
          onClose: () => Navigator.of(dialogContext).pop(),
        ),
      );
    },
  );
}
