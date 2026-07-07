import 'package:country_flags/country_flags.dart';
import 'package:flutter/widgets.dart';

/// A circular country flag (Figma "Country icons": circular, 24px, ISO alpha-2).
///
/// Backed by the `country_flags` package so all ~250 ISO countries are
/// available without bundling 231 individual exports. The Figma set is the
/// standard circular flag artwork, which this matches; swap to a Figma export
/// for a specific flag only if its artwork must differ.
class PoppaFlag extends StatelessWidget {
  const PoppaFlag(this.countryCode, {super.key, this.size = 24});

  /// ISO 3166-1 alpha-2 code, e.g. `TH`, `US`, `GB`.
  final String countryCode;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CountryFlag.fromCountryCode(
      countryCode,
      theme: ImageTheme(shape: const Circle(), width: size, height: size),
    );
  }
}
