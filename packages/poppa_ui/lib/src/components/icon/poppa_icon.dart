import 'package:flutter/widgets.dart';

import '../../tokens/colors.dart';

// Re-export the full Lucide set so consumers get `LucideIcons.*` for free.
export 'package:lucide_icons_flutter/lucide_icons.dart' show LucideIcons;

/// Standard icon sizes in the Poppa design system (Figma authors at 24, with
/// 20 for compact contexts).
abstract final class PoppaIconSize {
  const PoppaIconSize._();
  static const double sm = 20;
  static const double md = 24;
}

/// A pixel-exact Poppa icon — a thin wrapper over the Lucide set with the
/// design-system defaults (size 24, color `icon/primary/default`).
///
/// Figma "Icon" page = the Lucide library (1723 glyphs), single-color tinted
/// via the `icon/*` tokens. Use like `PoppaIcon(LucideIcons.search)`.
class PoppaIcon extends StatelessWidget {
  const PoppaIcon(
    this.icon, {
    super.key,
    this.size = PoppaIconSize.md,
    this.color = PoppaColors.iconPrimaryDefault, // #030712
  });

  final IconData icon;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Icon(icon, size: size, color: color);
  }
}
