import 'package:flutter/widgets.dart';

/// Poppa logo variant (Figma "Logo" page).
enum PoppaLogoVariant {
  /// Square app icon (mascot in a rounded square). Native 128×128.
  appIcon,

  /// Mascot mark only, no wordmark. Native 119×128.
  mark,

  /// Mascot above the wordmark. Native 128×178.
  vertical,

  /// Mascot beside the wordmark — the default logo. Native 355×128.
  horizontal,
}

/// The Poppa brand logo, exported from the Figma "Logo" page and bundled with
/// the package.
///
/// Provide [height] (most common) or [width]; aspect ratio is preserved. NOTE:
/// the bundled PNGs are 1× — for retina-crisp rendering at large sizes, swap in
/// SVG (flutter_svg) or the brand team's official logo files.
class PoppaLogo extends StatelessWidget {
  const PoppaLogo({
    super.key,
    this.variant = PoppaLogoVariant.horizontal,
    this.height,
    this.width,
  });

  final PoppaLogoVariant variant;
  final double? height;
  final double? width;

  static const Map<PoppaLogoVariant, String> _assets = {
    PoppaLogoVariant.appIcon: 'assets/logo/app_icon.png',
    PoppaLogoVariant.mark: 'assets/logo/mark.png',
    PoppaLogoVariant.vertical: 'assets/logo/vertical.png',
    PoppaLogoVariant.horizontal: 'assets/logo/horizontal.png',
  };

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      _assets[variant]!,
      package: 'poppa_ui',
      height: height,
      width: width,
      fit: BoxFit.contain,
    );
  }
}
