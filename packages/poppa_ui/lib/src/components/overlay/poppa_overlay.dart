import 'package:flutter/widgets.dart';

import '../../tokens/colors.dart';

/// Scrim opacity level (Figma "Overlay" set — black at 10 / 30 / 50%).
enum PoppaOverlayOpacity { o10, o30, o50 }

/// A full-bleed scrim using the Figma `surface/overlay/*` tokens.
///
/// Mirrors the Figma "Overlay" page (fileKey 1aHYp1CNL5AHI154KdRCHf): solid
/// black at 10/30/50% — no blur, no gradient. Drop it behind a dialog/sheet
/// (e.g. inside a Stack), or use the token directly as a `barrierColor`.
class PoppaOverlay extends StatelessWidget {
  const PoppaOverlay({super.key, this.opacity = PoppaOverlayOpacity.o30, this.child});

  final PoppaOverlayOpacity opacity;
  final Widget? child;

  Color get color => switch (opacity) {
        PoppaOverlayOpacity.o10 => PoppaColors.surfaceOverlay10pct, // #0000001a
        PoppaOverlayOpacity.o30 => PoppaColors.surfaceOverlay30pct, // #0000004d
        PoppaOverlayOpacity.o50 => PoppaColors.surfaceOverlay50pct, // #00000080
      };

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color,
      child: child,
    );
  }
}
