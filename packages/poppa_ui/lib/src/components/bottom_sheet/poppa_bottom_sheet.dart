import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../tokens/colors.dart';
import '../../tokens/radius.dart';
import '../../tokens/spacing.dart';
import '../../tokens/typography.dart';

/// Bottom sheet appearance (Figma `Appearance`: Light / Dark).
enum PoppaBottomSheetAppearance { light, dark }

/// A pixel-exact Poppa bottom sheet panel.
///
/// Mirrors the Figma "Bottom sheet" set (fileKey 1aHYp1CNL5AHI154KdRCHf):
/// grabber → optional heading → content, top corners radius/24, 24px bottom
/// padding, no shadow/divider. Use [showPoppaBottomSheet] to present it with the
/// 30%-black scrim.
class PoppaBottomSheet extends StatelessWidget {
  const PoppaBottomSheet({
    super.key,
    required this.child,
    this.appearance = PoppaBottomSheetAppearance.light,
    this.showGrabber = true,
    this.title,
    this.onClose,
    this.onBack,
  });

  final Widget child;
  final PoppaBottomSheetAppearance appearance;
  final bool showGrabber;

  /// Shows the heading row when non-null.
  final String? title;

  /// Trailing close (×) action in the heading.
  final VoidCallback? onClose;

  /// Leading back (←) action in the heading.
  final VoidCallback? onBack;

  bool get _dark => appearance == PoppaBottomSheetAppearance.dark;

  Color get _surface => _dark
      ? PoppaColors.surfaceStrongSecondary // #262626
      : PoppaColors.surfaceMainPrimary; // #ffffff

  Color get _content =>
      _dark ? PoppaColors.textPrimaryInverse : PoppaColors.textPrimaryDefault;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(PoppaRadius.r24),
        ),
      ),
      padding: const EdgeInsets.only(bottom: PoppaSpacing.s24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (showGrabber) _buildGrabber(),
          if (title != null) _buildHeading(),
          Flexible(child: child),
        ],
      ),
    );
  }

  Widget _buildGrabber() {
    return SizedBox(
      height: 15,
      child: Center(
        child: Container(
          width: 36,
          height: 5,
          decoration: BoxDecoration(
            color: _dark
                ? PoppaColors.iconQuaternaryInverse // #404040
                : const Color(0x4D3C3C43), // iOS grabber (un-tokenized)
            borderRadius: BorderRadius.circular(2.5),
          ),
        ),
      ),
    );
  }

  Widget _buildHeading() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: PoppaSpacing.s16,
        vertical: PoppaSpacing.s8,
      ),
      child: Row(
        children: [
          _headingIcon(LucideIcons.arrowLeft, onBack),
          const SizedBox(width: PoppaSpacing.s16),
          Expanded(
            child: Text(
              title!,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: PoppaTypography.headingH4.copyWith(color: _content),
            ),
          ),
          const SizedBox(width: PoppaSpacing.s16),
          _headingIcon(LucideIcons.x, onClose),
        ],
      ),
    );
  }

  Widget _headingIcon(IconData glyph, VoidCallback? onTap) {
    if (onTap == null) return const SizedBox(width: 20, height: 20);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Icon(glyph, size: 20, color: _content),
    );
  }
}

/// Presents [PoppaBottomSheet] with the Figma 30%-black scrim and keyboard
/// inset handling. Returns the value passed to `Navigator.pop`.
Future<T?> showPoppaBottomSheet<T>({
  required BuildContext context,
  required Widget child,
  PoppaBottomSheetAppearance appearance = PoppaBottomSheetAppearance.light,
  bool showGrabber = true,
  String? title,
  bool showClose = true,
  bool showBack = false,
  bool isScrollControlled = true,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: isScrollControlled,
    backgroundColor: Colors.transparent,
    barrierColor: PoppaColors.surfaceOverlay30pct, // #0000004D
    builder: (sheetContext) {
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(sheetContext).viewInsets.bottom,
        ),
        child: PoppaBottomSheet(
          appearance: appearance,
          showGrabber: showGrabber,
          title: title,
          onClose: showClose ? () => Navigator.of(sheetContext).pop() : null,
          onBack: showBack ? () => Navigator.of(sheetContext).pop() : null,
          child: child,
        ),
      );
    },
  );
}
