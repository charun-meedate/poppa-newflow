import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Status-bar content style — `onLight` = dark (black) content for light
/// backgrounds; `onDark` = light (white) content for dark backgrounds.
/// (Figma "StatusBar" `Dark Mode` = false / true.)
enum PoppaStatusBarStyle { onLight, onDark }

/// A pixel-approximate iOS status bar mock (Figma "StatusBar", 47px tall).
///
/// NOTE: an approximation — the real Figma uses SF Pro for the clock and a
/// flattened raster for the signal/Wi-Fi/battery cluster. Here the clock uses
/// the platform font and the cluster uses Lucide glyphs. Transparent background;
/// use it to top mobile screen frames so they match the Figma artboards.
class PoppaStatusBar extends StatelessWidget {
  const PoppaStatusBar({
    super.key,
    this.time = '9:41',
    this.style = PoppaStatusBarStyle.onLight,
    this.showNotch = false,
  });

  /// When true the widget draws the Figma mock clock + signal/Wi-Fi/battery at a
  /// fixed 47px — used by golden tests so renders match the Figma artboards.
  ///
  /// When false (the default, i.e. the real running app) it collapses to a
  /// transparent spacer the height of the device's safe-area top inset, so the
  /// *real* iOS status bar / Dynamic Island shows through instead of a second,
  /// conflicting "9:41" mock painted underneath it. The golden harness flips
  /// this on before rendering.
  static bool mockMode = false;

  final String time;
  final PoppaStatusBarStyle style;

  /// Draws the Dynamic-Island-style black pill centered at the top.
  final bool showNotch;

  Color get _content => style == PoppaStatusBarStyle.onDark
      ? const Color(0xFFFFFFFF)
      : const Color(0xFF000000);

  @override
  Widget build(BuildContext context) {
    if (!mockMode) {
      // Real app: reserve the OS safe-area top so content clears the system
      // status bar / Dynamic Island, but paint nothing (let iOS draw its own).
      final double top = MediaQuery.maybeOf(context)?.padding.top ?? 47;
      return SizedBox(height: top);
    }
    final Widget bar = SizedBox(
      height: 47,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              time,
              style: TextStyle(
                color: _content,
                fontSize: 15,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.3,
              ),
            ),
            Row(
              children: [
                Icon(LucideIcons.signalHigh, size: 17, color: _content),
                const SizedBox(width: 5),
                Icon(LucideIcons.wifi, size: 17, color: _content),
                const SizedBox(width: 5),
                Icon(LucideIcons.batteryFull, size: 20, color: _content),
              ],
            ),
          ],
        ),
      ),
    );

    if (!showNotch) return bar;
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        bar,
        Container(
          width: 172,
          height: 32,
          decoration: const BoxDecoration(
            color: Color(0xFF000000),
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
        ),
      ],
    );
  }
}
